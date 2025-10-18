using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ce0af3642dfc2024Controller : ControllerBase
    {
        private readonly ILogger<ce0af3642dfc2024Controller> _logger;

        public ce0af3642dfc2024Controller(ILogger<ce0af3642dfc2024Controller> logger)
        {
            _logger = logger;
        }

        // GET: api/ce0af3642dfc2024
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new
            {
                Id = new Random().Next(1, 100),
                Value = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomValue);
        }

        // GET: api/ce0af3642dfc2024/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new
            {
                Id = id,
                Value = $"Random value for ID: {id}",
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomValue);
        }

        // POST: api/ce0af3642dfc2024
        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var response = new
            {
                Message = "Data received successfully",
                ReceivedData = data,
                ProcessedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }

        // PUT: api/ce0af3642dfc2024/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            var response = new
            {
                Message = $"Item {id} updated successfully",
                UpdatedData = data,
                UpdatedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }

        // DELETE: api/ce0af3642dfc2024/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var response = new
            {
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }
    }
}