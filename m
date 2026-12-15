Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378706;
	b=EYb3WvKsKE1/f4n5a1lXSs3Rnn1aO4bUJmusvSi8CSIgYsHqSpziMQNn7QvrmsGF/5PU
	 3S7dQGYTGiJBpYtCb0HgMdbODB9XKoaedY5TfqSAEgW1tpb0XR/K3uERrqOV5PsHgv7mk
	 7QzFV8VutjCBwrfnZpRiOjBRfEaEKdamC0rpdivB981l3q+oqu8O9gVy9GVrPsj5Ml/x8
	 NnvWobIB5oU9iHdg/tFBk3fbHZyLEi4kYBwjrTnFbjVp39/ow/GHLMs+hcPzcOzskvpgD
	 /WmutUArk4AO7wqFn6Vyn8bhbhNJe96HDQWuLnicqFeTLpfSDxrHw8edNCndvq/uKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
	b=vCmed+7eRxWlZ/h0hcPXzNFfv7ligqFz4brOd/nOfCAH4BFFtKvHpGLfOwfRp9yhW14V
	 GWu0HVTm66mGdylt4V0rGmxP7G5LXufSnxidUUq0WJQCVQ1z0i1OPi2gKaYP9SFOD9mhL
	 VQIUhZMq3+fmpnt0G0vbQTaMMxiah4Ltsi7ZTZlt9n/hytaewdI/OGFL21W9crTXm2AuZ
	 le9XComxuMmyjQKXrGl1zWR6DvwQPwJsZROdi4rYcRNn/O4/yCQAc3ulbn6HuGPjYJTss
	 Z3wv0yuP6WZfOLiBs9re0sIrOVSgLqAbxVQL5ClUxRuzU8b5TOAgFZoUeazLscLFUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wZYay8Gt;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5D3606A321
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wZYay8Gt
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f11330e550so8357655ad.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797378705; x=1797983505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
        b=wZYay8GtwAiuooElrlp1UdGPC+mpQ4yn9/UAwDwCzF7hAVgX9WUNk4YXu/2te+fp/G
         gJ73qVcyOU5SlCmoGytqX+U7ayD/1NMLY8PdluNdjs6QseM9v7QlrzPYdq3yAjepcIkC
         HlK0V5U/io2DYeQo5RKKBPng5gRbu0G+rzB7lwl+TcdC3kOlWoIR87RqxOZZUaRTuFj4
         5olJYlyC5ksOdlZYHVkDnRl5qJTXLhVvECI6WwJ3tRU5syE+wxXDmdTb4uLgpfto7Y+T
         HEO0I/IWWgpbnCgiLm2MVUN+WFv8/IczivYMKnM1DOyfW4huI3BJk3c2ictZlmlaX36C
         BXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378705; x=1797983505;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
        b=dA9DKOe7IAQtlOcOsaTVDYOdzibUwNYRd6sruqvIfURBokzymIGMaOnsN+fcOCWcl+
         zR2URFEqLA8ijA9ee3avD9wHCP/ZPE/EEoRvtKZbJyXmh6nFkNXf/CiMvOOvMMSV2xT0
         1jo1ZYGH3gd5JLJutx1yRc0kt5XTzsrbmcN6tzZcmHiaD+LXlXX4BQc1hUjqZFFi0mux
         EgRTsOF8L/rU3t89Bndk7LDl2nXGzSV7uIn4V3gRI7U9f77Ed0AyGj3vH3sZJfE+BW2X
         IUHQ+S6B3+0CE4Abxna3qunKvj0Qhzc7cQBjo8FZoaPdqFRYGALJp14K9zOE7c3PaB8P
         XgMQ==
X-Forwarded-Encrypted: i=1; AL+hErFjIAtnCoI7Bz425Sgaz8Ez5BDtTeVZokiIvrgsWQUVHic91uq8zLimYmiGDSKiY5H3XjmDzCzimg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHEpPR7UiaZ1HQEIdUKJgt2h1KhNdaYqbur7Ch6wjD4EW7pGTb
	FI+uqnBBYmV/QYE7o/0CMsaz9yPs+HydG+d7rN7RW8IksFTO8o0y5tUdYA7RQblwpoA=
X-Gm-Gg: AZFdTZf923L1FA3dfljt13sreW7vrjJvdai+WkgtYvbZOLwUls/dBH42ARfeOXFJ90T
	ddgNvL8pxlQTwQRVpzfndQ7kX24ibv/v+VoafLRCSM13J0x8twexWk5k8RSJcteW67g/sD40Sur
	+rBuyk2aGPIqqi9PpRD5/FyXWtk/5jQyUv1zIhuzUAo/8B7uPH7cbfIE1Zwud2q0+RWtigS2Eqm
	X5iLTnk889hJ5Af9Ca1C5rwjUrlvKgJVnz01oVEltt0w5Sif9pILZrkOTfvLZE54z4DbsvUbobI
	kIYHVh8dIjU1wo0qGrvG+dQX0QDf0hTCqpAw06lUMSGUDafX6qSYlMQKC2f3b8M77/Rp1SHcUTa
	HSFIyvVAI8CtD6Fc+ffU95EDSPQF/rbFPkA4ErR80WFFqTI9aqehEkQSkT5ZK8MOgbMOImLYcg/
	jpwnQRwHRM7Gdn9NXg4tqwAoOa6LK8LznRmZqadjuLubBW4iRZHGCOCE7evPQqNCgU0oS/8KNYa
	MfPEOArCFBl1yVcv//aNH5Ttdi2IZzLdJlQruYbwcl4MeTqmGsREv7Rt0QspLqHS2flkIU0OUgH
	fqYA8bJVqsptVnBpbiX+0t4OBdAAB5l42C+xRRiWSUt7QGVA4N2SQKld6Oa+itVLTUXgpu+2C5l
	W+L32yKcVunbbnM08FWfJUykzolH+UJVPmhzTSl3o/vpadbrD
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr858768a91.7.1797378705343;
        Tue, 15 Dec 2026 15:51:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm6368985a91.11.2026.12.15.15.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:51:44 -0800 (PST)
Message-ID: <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
Date: Tue, 15 Dec 2026 16:51:43 -0700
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
Subject: Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG
 destination
To: Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:03 AM, Zixin Wang wrote:
> +void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_async_msghdr *iomsg = req->async_data;
> +
> +	/*
> +	 * No msg_name means the destination is whatever the socket is
> +	 * already connected to, which is not part of this request.
> +	 */
> +	if (!iomsg->msg.msg_name)
> +		return;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->sendmsg, &iomsg->addr,
> +				     iomsg->msg.msg_namelen);
> +}

Can a filter tell "no msg_name" apart from an AF_UNSPEC msg_name?
Both reach the filter as family == 0 with port and addr zero,
because io_populate_sockaddr_bpf_ctx() stores only the family for
anything that isn't AF_INET or AF_INET6.

IPv4 does not treat AF_UNSPEC as "no address". udp_sendmsg() takes
it as AF_INET and sends to the address and port in it:

	if (usin->sin_family != AF_INET) {
		if (usin->sin_family != AF_UNSPEC)
			return -EAFNOSUPPORT;
	}
	daddr = usin->sin_addr.s_addr;
	dport = usin->sin_port;

raw_sendmsg() does the same for family 0.

A policy has to allow family 0, or connected sends stop working. A
policy that does allow it can be bypassed with an AF_UNSPEC
msg_name. Reproduced: the filter above rejects AF_INET
127.0.0.1:9001 with -EACCES, but AF_UNSPEC 127.0.0.1:9001 is
allowed and the datagram arrives on port 9001.

Could the context carry an explicit "address present" bit, so the
no-msg_name case is distinct (pad[2] would hold a flags field)?
Another option is to fill in port and v4_addr for AF_UNSPEC when the
length covers a sockaddr_in. The explicit bit seems cleaner, since
the filter doesn't know the socket's family.

> SENDMSG and SENDMSG_ZC can pass a destination address in msg_name, which
> means a filter that only constrains CONNECT destinations can be bypassed
> by sending through an unconnected socket.

IORING_OP_SEND and IORING_OP_SEND_ZC can also carry a destination,
in sqe->addr2/addr_len. io_send_setup() copies it into kmsg->addr
and sets msg_name, and the patch doesn't populate a context for
either opcode. The filter for those opcodes still sees nothing. The
policy above therefore cannot be expressed for SEND short of
denying SEND outright. Reproduced: a sendto-style SEND to
127.0.0.1:9001 is delivered.

Should SEND and SEND_ZC get the same populate hook? One thing to
handle there: the plain SEND path, io_send_is_plain(), has no
req->async_data, so the hook must check for that before it looks
at msg_name. That path is only taken when addr2 is zero, so "no
async data" just means "no address".

-- 
Jens Axboe

