const hook = require('./hook');
const crypto = require('./crypto');

describe('hook.request.before package proxying', () => {
	test('decodes package URLs and sanitizes upstream audio headers', () => {
		const audioUrl =
			'http://bd-er.kuwo.cn:80/resource/song.mp3?from=bodian';
		const ctx = {
			req: {
				method: 'GET',
				url: `http://music.163.com/package/${crypto.base64.encode(
					audioUrl
				)}/123.mp3`,
				headers: {
					host: 'music.163.com',
					cookie: 'MUSIC_U=secret',
					referer: 'https://music.163.com/',
					origin: 'https://music.163.com',
					range: 'bytes=0-',
					'accept-encoding': 'gzip, deflate, br',
				},
				socket: {},
			},
		};

		hook.request.before(ctx);

		expect(ctx.decision).toBe('proxy');
		expect(ctx.package).toEqual({
			id: '123',
			url: audioUrl,
		});
		expect(ctx.req.url).toBe(audioUrl);
		expect(ctx.req.headers.host).toBe('bd-er.kuwo.cn:80');
		expect(ctx.req.headers.cookie).toBeUndefined();
		expect(ctx.req.headers.referer).toBeUndefined();
		expect(ctx.req.headers.origin).toBeUndefined();
		expect(ctx.req.headers.range).toBe('bytes=0-');
		expect(ctx.req.headers['accept-encoding']).toBe('identity');
	});
});
