require "spec"
require "../src/ara6111"

describe Ara6111 do
  it "identifies itself in three languages" do
    Ara6111.summary("en").should contain("ARA 6111")
    Ara6111.summary("pt").should contain("ARA 6111")
    Ara6111.summary("es").should contain("ARA 6111")
    Ara6111::FUNC["en"].empty?.should be_false
    Ara6111::FUNC["pt"].empty?.should be_false
    Ara6111::FUNC["es"].empty?.should be_false
  end

  it "has ideas in EN, PT and ES" do
    Ara6111::IDEAS.size.should eq(4)
    Ara6111::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and records" do
    Ara6111.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara6111::Task.new("a", true), Ara6111::Task.new("b")]
    Ara6111.tasks_done(tasks).should eq(1)
    records = [Ara6111::Record.new("kit", 1, true), Ara6111::Record.new("docs", 2)]
    Ara6111.checked_count(records).should eq(1)
    Ara6111.records_in_group(records, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 30)
    Ara6111.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara6111::Moment.new("17:30", "sunset"), Ara6111::Moment.new("09:00", "start")]
    Ara6111.sorted_moments(moments).first.note.should eq("start")
  end

  it "does leisure math" do
    Ara6111.budget_per_day(700.0, 7).should eq(100.0)
    Ara6111.budget_per_day(700.0, 0).should eq(0.0)
    Ara6111.water_liters(2.0, 25.0).should eq(1.0)
    Ara6111.water_liters(2.0, 31.0).should eq(1.5)
    Ara6111.trail_time_hours(9.0, 3.0).should eq(3.0)
    Ara6111.sunscreen_reapplications(5.0).should eq(2)
    Ara6111.sunscreen_reapplications(1.5).should eq(0)
    Ara6111.shade_breaks(3.0).should eq(4)
    Ara6111.servings_needed(6, 1.5).should eq(9.0)
    Ara6111.packing_weight([2.5, 1.25]).should eq(3.75)
    Ara6111.score_average([10.0, 8.0]).should eq(9.0)
    Ara6111.hobby_minutes_per_week(3, 40).should eq(120)
    Ara6111.collection_progress(18, 24).should eq(75.0)
  end

  it "states privacy in three languages" do
    Ara6111.privacy_note("en").should contain("never leave")
    Ara6111.privacy_note("pt").should contain("nunca saem")
    Ara6111.privacy_note("es").should contain("nunca salen")
    Ara6111.search_ideas("", "en").size.should eq(4)
    Ara6111.playbook("pt").size.should eq(7)
    Ara6111.leisure_notes("es").size.should eq(8)
  end
end
