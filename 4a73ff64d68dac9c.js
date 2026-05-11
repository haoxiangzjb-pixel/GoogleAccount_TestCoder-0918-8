/**
 * Google Cloud Function that returns 'Hello from GCF'
 * @param {Object} req - The HTTP request object
 * @param {Object} res - The HTTP response object
 */
exports.helloGCF = (req, res) => {
  res.status(200).send('Hello from GCF');
};
