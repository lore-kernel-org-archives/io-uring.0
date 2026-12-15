Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370476;
	b=qrKsJw1FFd/6TUmpJx/UjoynF8Rg2QGu23OoRYDh5OZ13dwgDB2aHfknz8bl+eGXC5dK
	 F3kOxiTxwf9G3c7UgJSOWz49ARvpnYEkMPrmKSF9y95fJaWmLVbVKh32Ww4eyWYa7DEug
	 kQlHGJhEO/cw2Q2ZhE3Xpr7WI4bWw71zBvC5hazjwNhDR7SpWDFOK7Y0mPMx8KBHfDiB8
	 Io5IIYiQoC5VzHkRJdtknuP0OpU0M1gGWCjVL1tqNavwFUCz42q+l8PQQWT/WitZNx8Bo
	 92ENQ8kkxRLIQNivNyQ7pkIr6ynYJaIobI1Mv5p2GBQD6A1zBKZ+Cd8Km+2Gl9uptmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
	b=jU74f6YlzGGShh5Ou72usaBGzPSNIqVAmbuCLgpoTLHsOCL1FYClOD4pTMwIYTUpSlOs
	 vhPCHaIn3s+kIaV6+ZHbEGZFzBr1rZgHJMT4or8PHwVqR3lVZI6jxMM60XU3wTgFUGLJu
	 Rnz4UXvNDjSCZgaiHZEV6Bzm1AFDQYHx/I0Yck4HmjTMJ6GGhdXfpvDAM/vjPwY0BJQrI
	 EEUJzygiT3f/OdMOW99BgIJQBN72pqW7dAre8DGSTFELR/wambr6KDOS5H3GCHFOWB1Gf
	 3m5y7Dm6KgvG93Iz3QjjWvAWdJStITcTRRwLSGUZKv+ZLCJ+csrfwKFGy2CJWL1cYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kr7B6LSR;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B049E606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 21:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B049E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kr7B6LSR
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so648957b3a.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797370475; x=1797975275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
        b=kr7B6LSR9v4m0T4yA3q6ZPXVg8yDuL/pUUyckXly0DAhBQ3gU9kjkbLkWgEoYluXl2
         B3i3dI3JG0jNTdhgKMhPiaWUmlYt0K4Zo8naK37C++ifdNBMoJcZMvY961+uS/gUWLIK
         5/1Cx7TYWq0iI9Uf2sqz4r6wCrCpb3AonD3sPr6pzMQTdM+CKrmTr4zyB5hhIbfcFJ9E
         J+EBYkbbyzzlKvIHxnH/d3+45KOhgCGb931kijJkIGXDM+DIKx7+q9ujpb9yHhMiUbhe
         1MXPXLNHknxpokYj0Pf8tbF7aUh5IJEh01VKsX7ZynNyWuLHLisBS5vFLt2OdwXH65ND
         GxRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370475; x=1797975275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
        b=vbDX7a9RsDwSiZzlMooId1IW5FdJV7+zEOnVFaeCSOrYs0KiVafTtA+BOKzFpy8qud
         i1prZ7ZJdKEtLk6RkLCzPuMbeU3MV2OMH2l0gGjnkjRoH7h+8pNJhzrxZ5eIWJ4dJkod
         FzdT6njBTMVhtk0a1CNyOl0FpzcBRX+v6Ox77zNBfpinZVefSrwMCAekQNuQdDD5AM1F
         sGCYy2mA2YtdenKL7RoT/7iTqteJ31QlOiCPYl4HEA84lwxfG5JQbMXPjObOZ4Dbc+dy
         pQ5imlQ+J+qisYtYWuHB4En9REFhhp/uiieCbq7OkjovaLlPnMzbksAeEHSKPRAmYpdr
         dTtw==
X-Forwarded-Encrypted: i=1; AL+hErG6dIenGtZUVx6GwTwRxcg3spQWEJkbRaAfqWPhMoLqRQewTpcTaKIAHPzTlmSQ32Nvo1zDwtR7KA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFB0zQQQ2NXhoXVXroj5Q/n0j1boGHmMqfr4zJXqBmkmIbiElFp
	XF+x157y2fZzadAzbT7xwax7Fl6X4W/mMTeGgQ7Vd8a+AiKUTfcA5RRPi3zbIZ6eLMg=
X-Gm-Gg: AZFdTZdEh7ExTEXdaleYAvDdjrhRstLU58vA8pQjq8cA2L4LR8FuDVTnJxZ6/p/E/hH
	2DdskqoEJxOwMWjCWnoY39FtlVqSIfcoK8SxKkH2gOkU1XXX+B8bMHKIObR20EG8XEqshd5XvfQ
	d4LPsKO+X8FIDlsXIuVigvPM6jnDWI4a3WiAV3j0wuThW4jfCRWKa6+bjmMp19hcnc7NP9GyKhm
	vZdGQupZy94dbJDdbxODA7le3Kb2qBqy8R4TMY6Vs5sh5Ub0rgQo3G/pCjP4y8xMmOCi6tHsJRJ
	kGNCOhQzA4xKPYTQvl5MzAwy3SKODdzhuV4zlo+WD7P6I+4NQ4s188XCbgcVQiF6Y7nwc08gbZs
	rEGgkphvULdETfXu7J/teMThU4qdZV9wROdmoaINndNnY8EfFTi0Tjs/zbXWC5BwJHJNV12DR3p
	CLC1QZ8flxJZs0J/mp5ZmpEiPUwL5srBPcd9ALf7J0u2EMc4rJ7Koo5LANJaz76D6i5kGWuMDFX
	BMTiRaBFGARz1pmhY5gfy0Mx+f1YN49DM7KvP/O8lNMxMoGqvAMmwFKwcJwYiUXG0XOC34/mwQ6
	KL6jExL4YALE+29tRhpfdDi7QpRBWHJe6YcthxW9d2SQ22m71n97JCJDk6GnP1giCSzdhObhITG
	UtntMH6sOAS77p2ei5C8BmhKbiomlPGH6MVY3CiIQOM9W8NYL
X-Received: by 2002:a05:6a00:ac8a:b0:8c6:37f1:16cb with SMTP id d2e1a72fcca58-8f0a3515fc3mr79041b3a.47.1797370474991;
        Tue, 15 Dec 2026 13:34:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3254896b3a.13.2026.12.15.13.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:34:34 -0800 (PST)
Message-ID: <a9f1f15c-adaf-480f-b0ff-a6b90299575d@kernel.dk>
Date: Tue, 15 Dec 2026 14:34:33 -0700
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
Subject: Re: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context for
 SENDMSG and BIND
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 9:43 AM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 03:03 AM Zixin Wang <w1355457260@gmail.com> wrote:
>> That means a policy that constrains CONNECT destinations can be bypassed
>> by using SENDMSG on an unconnected socket, and BIND cannot be filtered
>> by local address at all. The RFC patches extend the existing filter
>> context to those opcodes.
> 
> I don't think we need this. cgroup-bpf does it today, for both io_uring
> and syscalls:
> 
>   SEC("cgroup/sendmsg4")
>   int sendmsg4(struct bpf_sock_addr *ctx)
>   {
>           return ctx->user_ip4 == allowed_ip;
>   }
> 
> Same for cgroup/bind4 and cgroup/connect4.
> 
> With this series the task can still bypass the filter:
> 
>   request                               filter sees     kernel uses
>   ------------------------------------  --------------  -----------
>   sendmsg(2) to A                       nothing         A
>   SEND or SEND_ZC with A in sqe->addr2  no address      A

You're missing that the io_uring filters are explicitly cbpf so they can
be used in sandboxes, where ebpf is generally not allowed. cgroup-bpf is
more of an admin filter, ours are more like seccomp filters.

-- 
Jens Axboe
