using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ApiController_079b755ead9e7c9a : ControllerBase
    {
        private readonly ILogger<ApiController_079b755ead9e7c9a> _logger;

        public ApiController_079b755ead9e7c9a(ILogger<ApiController_079b755ead9e7c9a> logger)
        {
            _logger = logger;
        }

        // GET: api/ApiController_079b755ead9e7c9a
        [HttpGet]
        public IActionResult Get()
        {
            var data = new[]
            {
                new { Id = 1, Name = "Sample Item 1", Description = "This is a sample item", CreatedAt = DateTime.UtcNow },
                new { Id = 2, Name = "Sample Item 2", Description = "This is another sample item", CreatedAt = DateTime.UtcNow },
                new { Id = 3, Name = "Sample Item 3", Description = "This is yet another sample item", CreatedAt = DateTime.UtcNow }
            };

            return Ok(data);
        }

        // GET: api/ApiController_079b755ead9e7c9a/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Item {id}", Description = $"Description for item {id}", CreatedAt = DateTime.UtcNow };
            return Ok(item);
        }

        // POST: api/ApiController_079b755ead9e7c9a
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            _logger.LogInformation("POST request received at {Time}", DateTime.UtcNow);
            return Ok(new { 
                message = "Data received and processed successfully", 
                receivedAt = DateTime.UtcNow,
                id = new Random().Next(100, 1000) // Simulated new ID
            });
        }

        // PUT: api/ApiController_079b755ead9e7c9a/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            _logger.LogInformation("PUT request for ID {Id} at {Time}", id, DateTime.UtcNow);
            return Ok(new { 
                message = $"Item {id} updated successfully", 
                id = id,
                updatedAt = DateTime.UtcNow 
            });
        }

        // DELETE: api/ApiController_079b755ead9e7c9a/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("DELETE request for ID {Id} at {Time}", id, DateTime.UtcNow);
            return Ok(new { 
                message = $"Item {id} deleted successfully", 
                id = id,
                deletedAt = DateTime.UtcNow 
            });
        }
    }
}