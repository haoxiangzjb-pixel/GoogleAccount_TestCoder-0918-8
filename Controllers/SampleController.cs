using Microsoft.AspNetCore.Mvc;

namespace Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new { Message = "Hello from Sample API", Timestamp = DateTime.UtcNow };
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var sampleData = new { Id = id, Name = $"Item {id}", Description = $"Description for item {id}" };
            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            if (data == null)
                return BadRequest("Request body cannot be empty");

            // In a real application, you would validate and process the data
            var response = new { Success = true, Message = "Data received successfully", ReceivedAt = DateTime.UtcNow };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            if (data == null)
                return BadRequest("Request body cannot be empty");

            // In a real application, you would update the resource
            var response = new { Success = true, Message = $"Resource {id} updated successfully", UpdatedAt = DateTime.UtcNow };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            // In a real application, you would delete the resource
            var response = new { Success = true, Message = $"Resource {id} deleted successfully", DeletedAt = DateTime.UtcNow };
            return Ok(response);
        }
    }
}