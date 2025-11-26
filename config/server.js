module.exports = ({ env }) => ({
url: env('APP_URL'), // https://strapi.your-domain.com
proxy: true,
host: '0.0.0.0',
port: env.int('PORT', 1337),
app: {
keys: env.array('APP_KEYS'),
},
});