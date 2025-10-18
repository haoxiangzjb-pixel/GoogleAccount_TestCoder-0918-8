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
            var randomValue = new { Id = new Random().Next(1, 100), Name = "Random Item" };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            var randomValue = new { Id = id, Name = $"Random Item {id}" };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            if (value == null)
                return BadRequest("Value cannot be null");

            return Ok(new { Message = "Value received successfully", ReceivedValue = value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            if (value == null)
                return BadRequest("Value cannot be null");

            return Ok(new { Message = $"Value with ID {id} updated successfully", ReceivedValue = value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            return Ok(new { Message = $"Value with ID {id} deleted successfully" });
        }
    }
}