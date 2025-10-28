using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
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
            var randomValue = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            var randomValue = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };

            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Create([FromBody] RandomItemModel model)
        {
            if (model == null)
            {
                return BadRequest("Model cannot be null.");
            }

            var createdItem = new
            {
                Id = new Random().Next(1, 1000),
                Name = model.Name ?? "Unnamed Item",
                Value = model.Value,
                CreatedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(GetById), new { id = createdItem.Id }, createdItem);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] RandomItemModel model)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            if (model == null)
            {
                return BadRequest("Model cannot be null.");
            }

            var updatedItem = new
            {
                Id = id,
                Name = model.Name ?? "Updated Item",
                Value = model.Value,
                UpdatedAt = DateTime.UtcNow
            };

            return Ok(updatedItem);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            // In a real application, you would delete the item from your data store
            _logger.LogInformation($"Item with ID {id} was deleted.");

            return NoContent();
        }
    }

    public class RandomItemModel
    {
        public string? Name { get; set; }
        public double Value { get; set; }
    }
}