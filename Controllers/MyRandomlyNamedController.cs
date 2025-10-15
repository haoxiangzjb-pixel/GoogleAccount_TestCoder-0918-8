using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class MyRandomlyNamedController : ControllerBase
    {
        private readonly ILogger<MyRandomlyNamedController> _logger;

        public MyRandomlyNamedController(ILogger<MyRandomlyNamedController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var result = new
            {
                Message = "Hello from the randomly named controller!",
                ControllerName = "MyRandomlyNamedController",
                Timestamp = DateTime.UtcNow,
                RandomValue = new Random().Next(1000, 9999)
            };

            return Ok(result);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest(new { Error = "ID must be a positive number" });
            }

            var item = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = $"This is a randomly generated item with ID {id}",
                CreatedAt = DateTime.UtcNow
            };

            return Ok(item);
        }

        [HttpPost]
        public IActionResult Create([FromBody] dynamic data)
        {
            if (data == null)
            {
                return BadRequest(new { Error = "Request body cannot be empty" });
            }

            var response = new
            {
                Success = true,
                Message = "Data processed successfully",
                ProcessedAt = DateTime.UtcNow,
                Data = data
            };

            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
            {
                return BadRequest(new { Error = "ID must be a positive number" });
            }

            if (data == null)
            {
                return BadRequest(new { Error = "Request body cannot be empty" });
            }

            var response = new
            {
                Success = true,
                Message = $"Resource {id} updated successfully",
                UpdatedAt = DateTime.UtcNow,
                Data = data
            };

            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest(new { Error = "ID must be a positive number" });
            }

            var response = new
            {
                Success = true,
                Message = $"Resource {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };

            return Ok(response);
        }
    }
}
