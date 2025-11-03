# This is a randomly named Crystal file demonstrating usage of the Shards package manager
require "json"

# Example: Simple class that uses JSON (which comes with Crystal standard library)
class RandomApp
  def initialize
    @name = "Random Crystal App"
    @version = "0.1.0"
  end

  def run
    puts "Hello from #{@name} v#{@version}!"
    puts "This app uses Crystal's Shards package manager."
    
    # Example of JSON usage (part of standard library)
    data = {
      "app" => @name,
      "version" => @version,
      "features" => ["JSON parsing", "Shards package management", "Crystal awesomeness"]
    }
    
    puts "Sample JSON output:"
    puts data.to_json
  end
end

# Create and run the app
app = RandomApp.new
app.run

# Example of how you would use an external shard (uncomment when you add shards)
# require "some_shard"  # This would be added after running `shards install` with a dependency