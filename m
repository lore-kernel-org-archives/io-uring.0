Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892391;
	b=NMtNiYWOTg2tsimzwELe0q2mgM5f0jfihelilRvJde1zrbgMC4Gkwzoec+DkJuEjrQtJ
	 rwgqX2kp+Sy6Js7e8nv+3ABFKbwYLIZwfDXLAFP7a4B1davD+/FTMNWM/d+D5bMAN0nt5
	 VbBAVr4cuVEq6Ml8sr4Fy7Tc+S2l+3KGDXNsieGoPccpD4+cGjm8fh0H9BRC2y1rZD4sE
	 B55Y0Sau0KHGggU+U0+DfZ/ef/bd/PLZs5KazkdIawXiBi6OkllW+UqeHbAoSDqIgmF5V
	 PpJCgRl/E3vEihGjZ+1BEAUFQOUxyWTwYja90Nu721w90tXfs0wqVG3lKvp3bXjRSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
	b=rHI1ukuwvK3Y5a2wUvdotzCmalt3EPEw7OGzQv7Z0XgPd7RLLb2UU3Ri7ehB0cKKkrea
	 qpXt9JzbFfBS4HzxqPREgMXpWuzy7nSGnyWWmoiYZ/SGburiHcoI/IQOMmlJVkw1mWFHq
	 XAtmBJzIs1D/qRoSyDgRekAke2dF75EFRwgvdhDLrzd+RVe068hQt2FtlG3voA4C+cJID
	 WlPIyWVl5wytHPwmE0LBw6ePtfDI0uC0wDeQXadjwlLpyA101HBX9hCv/f0zFun/CvVy2
	 EQKC0thzpRxJj7AQYgbSabkMeGY9qbogmspAdQkUoCJTUKubCbBC1WZMxNd6zRaOm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6fyhxId;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1CB606A31A
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 22:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6fyhxId
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso74341f8f.3
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 14:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892389; x=1798497189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
        b=K6fyhxIdWNCTEgzswF0U+KwP0HpmkqGAZIqiS9ePbZ/d2UPpfDveqghLjSCezNcEbE
         abiPMYFn5CAwP3/lUQIdlDtvfJlUXiBMs7nEk4m6yO7sO6zHv0PUcxhZy1qpOnoztcvV
         RUD55D2pFNBtCX7ZXFYlBB2CpfLt4IsftpJDPnaRzUbR6sG6TlWHR/906qoAlykZhFrS
         dgkdGaX6PxOxCLykWxYGDcW/phDx4bFum+sjKcDSVVcuaSNndD2eH3/Xv8yuUcnauLUl
         ewDqHV9U+0taGKhORRS0q6GBwtL5vgee7l9vrDWvErvlXI3AR6/4EwViCqKNsSMF9Glp
         hMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892389; x=1798497189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
        b=qCyj+0bW8tTh8bkwf/C/vphP++jy37QAQDG9zrFSkMpXUibPnZD+Kof+haSpJI/2+1
         k3R1zJoh0uniOMB5KtlVzFe0VvHZkEOdquCCoATEyL7E3fA6SYIDCnRhS1fqLWMEUYgJ
         7CQK5M3FzT/IQ3duntxef1IG/ofdQv2bb0fT/321v15INLncABuGuHTnQ6A5KSk7jPvW
         HvIKvs+CNGPm3WcLEQaNxaWueBOiEDg9/UEfacYHZI+uThQcyb/GOJ6GU2BwdBNxzF+D
         R4MqCPNDwKTI2Yg0aQGoTMDNuY1VIX+LsWFUMKhw2nx88BYjUdLH5XPH/Ux1Nkq26H6V
         PYaQ==
X-Forwarded-Encrypted: i=1; AL+hErEsUg+JZW6n9ijHly9Y+Ck44brm2aMlzzAGdG5qjz8XoxGPScJD1lgVT9jzLLgQK0gFMzUtQTe8Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYVUQnVRfuos10hk4RK5fgYvGbkVcwqVtNuSlIPyeh+72WLer4
	Inx/g+CwhOkbClrHpZQL7VwUIXe9Pe42b58pXvWoYlpLop/QiiXeOCCm
X-Gm-Gg: AZFdTZcBEUgWqyRV00Si5E2oog9UFuCgRznR+xGFaoXjjP4rLdB7cige4BrEPB/TLC0
	7zAOfQoFKpasr9OcYQ0ZT9XMrnK5l94hmGKPGjUv1YUJDAjcanXWygOKWDV+EeKqPukoZzhpSEh
	1YkN7ZJeW9g6LhTXIHxdADKmYUMgFY5k6H00LDgZply+XpMJUyz2P6B8FHjjxSU4sOEIJ3CAu4B
	dUKVrSAn8RhG1ReX4jyNEX96VyAZVXyAfmA/r0i3KiUtf0wPGJY69l1i9FJxf8X4aWLmom4R03g
	tAAathzKSabnRFoJoo/6h5NIAAmGTz0UvSUJm1sNEttveOPnG73KaOSswzMC8JwXwMfJ3WM0HGI
	umq1wmDCYyAT9QLsryM9UDOPo9OVVWVkChYsV8LXxAdEmMUgYDLJx5jUFqe2W+bM145g9D+EYoS
	QLwbkw/zZbch3KP0UnZPHAV9iN8BCyUmo+YhDXIuszhw9TF91YM2IbzmfQtFyEt2vFCRqiG/4iU
	kfld3c6kRb4kt3nmOukqK0aWCN0plnEkOn056+13ZhP4WTFfbXIOO93AzjPIrnVIYdBEI85IcA9
	RW6mltDHzQ6y7kxChLOwvAtCWZ/g4zGalnuF4eJl4gHQ0OBG6eyDGkoisNKm4RJp5FqobC+pOMc
	kn+3sIkbDYJAy4LdYT5PaNTGiBgxjEwiLxySQj5FXlZAsPS9vDqjvZta9BnIZchbkCFCVhXAKiJ
	scU2jwcXQrk5FrPPLts1vkdQVj
X-Received: by 2002:a05:6000:4516:b0:4ec:c9bb:383d with SMTP id ffacd0b85a97d-4f00dc0263cmr86312f8f.26.1797892389009;
        Mon, 21 Dec 2026 14:33:09 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm20136340f8f.16.2026.12.21.14.33.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:33:08 -0800 (PST)
Message-ID: <926da849-702c-4664-83e5-e7c176e9706c@gmail.com>
Date: Mon, 21 Dec 2026 22:33:05 +0000
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] io_uring: defer fput for bpf_link files
To: Yun Wang <arsenova@a7snv.com>, Jens Axboe <axboe@kernel.dk>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219034738.2729132-1-arsenova@a7snv.com>
 <20261219034738.2729132-4-arsenova@a7snv.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261219034738.2729132-4-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:48, Yun Wang wrote:
> Commit aa001b5a2660 ("io_uring: put request files before posting the
> completions") changed __io_submit_flush_completions() to drop normal
> (non-fixed) request files of non-shared, non-reissued requests with
> __fput_sync() while holding ctx->uring_lock, keeping io_uring files
> deferred because releasing one takes its uring_lock.
> 
> Releasing a BPF_LINK_TYPE_STRUCT_OPS link attached to an io_uring
> context has the same problem. In io_uring/bpf-ops.c, the established
> lock ordering is io_bpf_ctrl_mutex -> ctx->uring_lock (enforced by
> bpf_io_reg(), bpf_io_unreg(), and io_unregister_bpf_ops()). When
> io_req_put_file(req, true) drops the last reference to such a bpf_link
> file under ctx->uring_lock, __fput_sync() synchronously runs:
> 
>    bpf_link_release()
>      bpf_link_put_direct()
>        bpf_link_free()
>          bpf_link_dealloc()
>            bpf_struct_ops_map_link_dealloc()
>              bpf_io_unreg()
>                mutex_lock(&io_bpf_ctrl_mutex)
>                io_eject_bpf(target_ctx)
>                  mutex_lock(&target_ctx->uring_lock)
> 
> This inverts the lock order to ctx->uring_lock -> io_bpf_ctrl_mutex ->
> target_ctx->uring_lock:
> - On a single ring inside io_run_loop(), submitting a batch that drops
>    the last reference to the ring's own bpf_link fd immediately
>    self-deadlocks on ctx->uring_lock while holding the global
>    io_bpf_ctrl_mutex. Because io_bpf_ctrl_mutex is never released, any
>    subsequent bpf_io_reg(), bpf_io_unreg(), or teardown of another ring
>    with bpf_ops attached (io_ring_ctx_free() -> io_unregister_bpf_ops()
>    running on a kworker) also blocks permanently in D-state.
> - Across two rings, it triggers an AB-BA lock inversion and same-class
>    uring_lock nesting against concurrent bpf_io_reg()/bpf_io_unreg()/
>    io_unregister_bpf_ops().
> 
> This was found while experimenting with io_uring BPF ops: closing a
> bpf_link fd with IORING_OP_CLOSE while another request still held a
> reference to it made lockdep report a deadlock. The reproducers for
> the cases above were then written with the help of an LLM.
> 
> When CONFIG_IO_URING_BPF_OPS is enabled, also release bpf_link files
> with fput() as is already done for io_uring files, so ____fput() runs
> from task_work after ctx->uring_lock has been dropped and loop_step()
> has returned.
> 
> Deferring the eject inside bpf_io_unreg() instead doesn't work: its
> callers treat the ops as detached once ->unreg() returns. Both
> bpf_struct_ops_map_link_dealloc() and bpf_struct_ops_map_link_detach()
> (BPF_LINK_DETACH) put the map immediately afterwards, and the latter
> then wakes up pollers of the link fd with EPOLLHUP. With a deferred
> eject, user space would be told the link is detached while the ring may
> still run its programs.
> 
> This defers every bpf_link file, not just io_uring_bpf_ops links.
> Telling those apart would mean inspecting file->private_data, and the
> others only go back to the deferred release they had in 7.3; bpf_link
> files can't be executed, so the ETXTBSY problem that the synchronous
> put was added for doesn't apply to them.
> 
> Fixes: aa001b5a2660 ("io_uring: put request files before posting the completions")
> Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
> Signed-off-by: Yun Wang <arsenova@a7snv.com>
> ---
>   io_uring/io_uring.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c8690157a..e1f984b6d97b 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -60,6 +60,7 @@
>   #include <linux/security.h>
>   #include <linux/jump_label.h>
>   #include <linux/kcov.h>
> +#include <linux/bpf.h>
>   
>   #define CREATE_TRACE_POINTS
>   #include <trace/events/io_uring.h>
> @@ -990,8 +991,12 @@ static void io_req_put_file(struct io_kiocb *req, bool sync)
>   		return;
>   
>   	WRITE_ONCE(req->file, NULL);
> -	/* releasing a ring may wait on other rings, keep that deferred */
> -	if (sync && !io_is_uring_fops(file))
> +	/*
> +	 * Releasing a ring or a bpf link may acquire uring_lock on this or
> +	 * another ring, keep that deferred.
> +	 */
> +	if (sync && !io_is_uring_fops(file) &&
> +	    !(IS_ENABLED(CONFIG_IO_URING_BPF_OPS) && is_bpf_link_file(file)))
>   		__fput_sync(file);

That's some nasty __fput_sync crawled in here. It's probably fine as
a quick fix unless the bpf folks are against the helper.

-- 
Pavel Begunkov

