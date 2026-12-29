const { api, json } = require('../server');

module.exports = async (req, res) => {
  try {
    await api(req, res, new URL(req.url, `https://${req.headers.host}`));
  } catch (e) {
    console.error(e);
    json(res, 500, { error: 'server error' });
  }
};
