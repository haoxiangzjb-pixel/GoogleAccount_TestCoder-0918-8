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
            var sampleData = new { Message = "Hello from Sample Controller!", Timestamp = DateTime.UtcNow };
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var sampleData = new { Id = id, Name = $"Item {id}", Description = $"This is item number {id}" };
            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            if (value == null)
                return BadRequest("Invalid data");

            _logger.LogInformation("New item created");
            return CreatedAtAction(nameof(GetById), new { id = 1 }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            if (id <= 0 || value == null)
                return BadRequest("Invalid ID or data");

            _logger.LogInformation($"Item {id} updated");
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation($"Item {id} deleted");
            return NoContent();
        }
    }
}