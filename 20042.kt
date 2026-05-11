data class Libro(
    val titulo: String,
    val autor: String,
    val isbn: String,
    val anioPublicacion: Int,
    val genero: String? = null,
    val numeroPaginas: Int? = null
)
