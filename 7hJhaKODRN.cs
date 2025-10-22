using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        private readonly ILogger<SampleDataController> _logger;

        public SampleDataController(ILogger<SampleDataController> logger)
        {
            _logger = logger;
        }

        // GET: api/sampledata
        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Sample Item",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(sampleData);
        }

        // GET: api/sampledata/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var sampleData = new
            {
                Id = id,
                Name = $"Sample Item {id}",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(sampleData);
        }

        // POST: api/sampledata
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

        // PUT: api/sampledata/5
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

        // DELETE: api/sampledata/5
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