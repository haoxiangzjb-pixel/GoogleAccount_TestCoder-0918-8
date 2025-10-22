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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomData);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomData = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomData);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] dynamic requestData)
        {
            var response = new
            {
                Success = true,
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow,
                ProcessedId = new Random().Next(1, 1000)
            };
            
            return Ok(response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic requestData)
        {
            var response = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                UpdatedId = id,
                UpdatedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var response = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully",
                DeletedId = id,
                DeletedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }
    }
}