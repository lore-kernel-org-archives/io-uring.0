Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378715;
	b=XCw4Zs3hxmYJcn3BEecCtBe/NdSt/zqWTK4RXSGqjKgkbuiMmvAhxgpo51Lf7oupmxZr
	 /K1YV+txE9Yu54srZb2cmo3jEAw9RixTdRmTM4ipxvOeFmDUwDENrmr0q0yzod84VUqAi
	 ICrjC+tvRsVsAuM3h14ZQjDFSEGwRuNn97MTFgP7A7oU96d31lT2hjlISeVy85OT8nyBw
	 oUyRbmuTKEOWy6Ghs24Mlc8JFR1A6YJCA5dQimEHTW+Qx2lDQn1unHU/mU0xfH6QKJvyi
	 2uE6afDjvaOEr9bUAqXDXljz3a8JAQu+US91ZtG9/TOQp/WbiGVQxZZca7cpxEeyEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
	b=0bGLLc7uLTWvJVOmXj7qbwr2ybLmTfJiqe6THt5b1rt+2G0c1iKCGF6W3+MBtPv6k0Xk
	 qdqlRFPjNICojvO4y43jmGODkFuQ1PcXJQmdPDawoddNkWjhK47U+Z8qFkmrDoF6m3Yla
	 281qkarsSERGiYOZiL7ljRP/FSm1ose0XBdmIbp/S2UDp002KDaxGpPFtYfpLt88frIkA
	 Yz1FbPbMwAdUddIbf3RkGmtZrRV31B7VjO/lF7rqZBzaMAkVCPt6co0yoksM50Tf3d8l3
	 QDe/MGV/K6egHsbK9GHvpaQneLJ/nAnoHmEckYqZ4fKJLJw0h0K+K1LCks5G0/ZB0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JX3GG3ht;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88D606A321
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA88D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JX3GG3ht
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so665910b3a.2
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797378714; x=1797983514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
        b=JX3GG3htDOSJThNlyAnZKTrpcucX0cbAAQ3SMmd/VwhddW7ppJFx1+gckoUZXY3A2Z
         IUhmw//HKwk4Bngg+Ax6EN08qsIvMPUvf/NrI9ECEuudhROykkqmDr0cTlJ3D5Yg4vkQ
         ZlKRFw/3Lw8SKuW6MuD0BuKXqImjeuHUhdkve5oRp1qEcE6zZxWrhR+KVXdqwi5H9fyv
         x4O43CIa2zCnakUp7v10/s4ifINrJ0U/Q1tPd31NYwJXnlOi15wmWmNrSBz5LTgYVcxw
         UjEmUujI+iqg10uK9/6tOtABTaeeoAwYpViWexDT0y/bGsqy0WA24WQSL5RiVckyxVTu
         qWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378714; x=1797983514;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
        b=ANrjPVFj/bpX4AG4x2IfgWwRppu7Vg2wdCaOfSq5HTjK9nOFzk4L2FulZX8R2phSYU
         HXq5Iv7TFkN7sFyMXSMph6PsEwQ8G+Szu4PeV8NLwCl1Gg03u3mFouttjTUQj/bDg9/V
         LzWCXPGkV7iT8hDoKrzNdwTFqdiWx5V164b3kLqaY3s+CUG92a0Dn4W9zXrQUgZdHO5e
         U1SCAA57xbGgpWhpMXtfVntsnIjcdmnqQqkIsx4zDw8lCcio1pejxD/UeEZdZshnVDuL
         lR2jDvNZUexrz/l/mVLBY8OzxSY1a2D3B3zdDIPf30eH/xEPdD8vZ2RF3r3vOva/8Oc3
         5RFQ==
X-Forwarded-Encrypted: i=1; AL+hErGdfN1ApAabSMxW9jCOte6ACrOEH5lJkdkxG2QjojJYUkBWM5H+Po1lT8+vsqiAIT6Pw7HYBfwq9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHH2QCUjK66CDcYjB8txPLN+c84wMQgkN58qUW74pj8IXEj8inl
	xZq4m3ZExVaycBvO6yzp+EQrVhh3S69v89AsvTdkrhSQf+gmL3luxvOGoDUf1ho3W6A=
X-Gm-Gg: AZFdTZe/P/AK+yTAOuit0EpVSaRJRq0oXY4eeWGVXBWjZ19x+V2MAoHFuPsPNksloQn
	U8kck588Y8Z77fN9rChTcu+2ks/StTLxTAtB8Ag4deXmo1wf/g5uBe0AxEoD1DNX7l+5ZkLbDQo
	Q9SEL2E3qFWBE+kvZUWG+XYDFcQUMMXdy8ESGhQFuSC/k/PW5xpkR9HGkuz5WNawcH8yb4f7DfC
	VXSNDwxYzGJLsokU6ujqFOHqimIya9mjlSakRPNQPC63cqTffDJiQpTWRspLlfv8H1+Ov94xppT
	vG2NTjGUOTpZllYJ+Y/bN5UaxZ8+xy82txhBWom3qN0TjTHeCachnfXK5x2BKtkzTpXiRC3DTEb
	Z8UHVvxCTlMiJDgxEZL2olKsQtbwb1rAN7gVwvgPyui1gUHug6acovtjj0LnqO+uHskxRP5JYSm
	9MKb8KMbO/x0eau9MadxAXtbLi8q5BPIp73uN8dOcJoh+DaUYuzfT90C/xSOWvAQNUEi4od7WG1
	xArqG1tvkue3lm63U527Y9xvwHENo/AS/nTI/2CfYkjEotXepDDd2VVokZC0ORlysN5XaqEULER
	y+sAVEIsNFtH4lQlJ6QCvu5wopeAnIy2tNlBO1jiCetLPiSRxEy7LX/x09aSO0SL02LNwzEHodR
	UxdVgn2y3BRu82fupYcB5NyPriAWy64LV2EgDoRgJuCgI+SEEdB7f8mhkBEFlXlvx5FPP6g==
X-Received: by 2002:a05:6a00:440d:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8f08dd88567mr409379b3a.52.1797378714226;
        Tue, 15 Dec 2026 15:51:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm3230105b3a.36.2026.12.15.15.51.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:51:53 -0800 (PST)
Message-ID: <cdd51069-8be6-4125-916e-f0d31aba04c6@kernel.dk>
Date: Tue, 15 Dec 2026 16:51:52 -0700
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
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
To: Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
Content-Language: en-US
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:03 AM, Zixin Wang wrote:
> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss = req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
> +}

Same AF_UNSPEC problem for bind. On IPv4, inet_bind_sk() accepts
AF_UNSPEC when the address is INADDR_ANY, and it still binds the
port in it:

	if (addr->sin_family != AF_INET) {
		/* Compatibility games : accept AF_UNSPEC (mapped to AF_INET)
		 * only if s_addr is INADDR_ANY.
		 */
		err = -EAFNOSUPPORT;
		if (addr->sin_family != AF_UNSPEC ||
		    addr->sin_addr.s_addr != htonl(INADDR_ANY))
			goto out;
	}

The filter sees family 0 with port 0. A filter that denies port
9002 rejects AF_INET 0.0.0.0:9002, but an AF_UNSPEC bind to the
same address succeeds and getsockname() shows port 9002.

Unlike sendmsg, a bind filter can deny family 0 outright, since
there is no "no address" case. But nothing in the UAPI comment says
so, and a port-only policy fails open. Should AF_UNSPEC be
populated like AF_INET here? At least the header comment should
warn about it.


On the cover letter's question 2: zeroing for "no msg_name" is the
right idea, but per the above it needs to be distinguishable from
an AF_UNSPEC address.

-- 
Jens Axboe
