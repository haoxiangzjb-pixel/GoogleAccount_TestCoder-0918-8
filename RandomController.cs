using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new
            {
                id = new Random().Next(1, 100),
                name = "Random Item",
                timestamp = DateTime.UtcNow
            };
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");

            var randomValue = new
            {
                id = id,
                name = $"Random Item {id}",
                value = new Random().NextDouble() * 100
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("Received POST request with data");
            return Ok(new { message = "Data received successfully", receivedAt = DateTime.UtcNow });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");

            _logger.LogInformation($"Received PUT request for ID {id}");
            return Ok(new { message = $"Item {id} updated successfully", updatedAt = DateTime.UtcNow });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");

            _logger.LogInformation($"Deleting item with ID {id}");
            return Ok(new { message = $"Item {id} deleted successfully", deletedAt = DateTime.UtcNow });
        }
    }
}