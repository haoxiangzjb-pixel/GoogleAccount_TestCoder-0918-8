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

        [HttpGet]
        public IActionResult Get()
        {
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            
            var result = new
            {
                Message = "Random endpoint called successfully",
                RandomNumber = randomNumber,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(result);
        }

        [HttpGet("generate/{count}")]
        public IActionResult GenerateNumbers(int count)
        {
            if (count <= 0 || count > 100)
            {
                return BadRequest("Count must be between 1 and 100");
            }

            var random = new Random();
            var numbers = new List<int>();

            for (int i = 0; i < count; i++)
            {
                numbers.Add(random.Next(1, 1000));
            }

            return Ok(new { Numbers = numbers, Count = count });
        }

        [HttpPost("process")]
        public IActionResult ProcessData([FromBody] dynamic data)
        {
            if (data == null)
            {
                return BadRequest("No data provided");
            }

            var processedData = new
            {
                OriginalData = data,
                ProcessedAt = DateTime.UtcNow,
                Status = "Processed",
                Id = Guid.NewGuid()
            };

            return Ok(processedData);
        }
    }
}