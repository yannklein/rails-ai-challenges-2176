class FakeJob < ApplicationJob
  queue_as :default

  def perform
    start_time = Time.now.sec
    puts "I'm starting the fake job (#{start_time})"
    sleep 10
    puts "OK I'm done now (#{start_time})"
  end
end