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
            var random = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString() 
            };
            return Ok(random);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomItem = new { 
                Id = id, 
                Value = $"Random Value {id}",
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomItem);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel model)
        {
            if (model == null)
            {
                return BadRequest("Model cannot be null");
            }

            var result = new { 
                Id = new Random().Next(1, 1000), 
                Value = model.Value,
                Processed = true
            };
            
            return CreatedAtAction(nameof(GetById), new { id = result.Id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel model)
        {
            if (id <= 0 || model == null)
            {
                return BadRequest();
            }

            var updatedItem = new { 
                Id = id, 
                Value = model.Value,
                Updated = DateTime.UtcNow
            };
            
            return Ok(updatedItem);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            return NoContent();
        }
    }

    public class RandomInputModel
    {
        public string? Value { get; set; }
        public int Number { get; set; }
    }
}