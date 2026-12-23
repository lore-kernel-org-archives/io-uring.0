Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996552;
	b=uG/jazIjUzvo/Hf7LVmcTyW03nRR+9hoj7dEaUKApHPPjZlRR7wR3bMqE43pqAlMX34I
	 ABxIGQpJkIEkni2gpoB9b3uJJm5j3ErLqGijmk9ZTyf+dzs0ZwF34VJ4SYUeGn7lebS15
	 uoXJmRxXf6ZhkIX8TQQ8luvURrZEVFYKuJgHzH8rM2Y7JOFxZyoi/VseFt57I/YxcJkCv
	 FPkATqAskzy/MXSN2HyCsdK+Yhj1Pf7USZZkld9oX+eh+DJgjpVg7RGqErtALFGkweCEo
	 vg+nXqlrObWG57AkjmfzSafyQub/SMFF8eLDYhHXEBUYU6TC0mLLiw64pMeA2qiH2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
	b=mNXbOb2LyAsZRzoxgAB266OxFSAZt8WUg1g6a6Agg8jbvUaCfg+sOTWn/ANSecxY+ffz
	 SDxuS0na50Ar8+vJ+j5NuvjtyKoJgWk4NJCsZeh9RNb15hq4HxZmSJjxlziyFsxbzg+or
	 133YS6i8mNLFJsNkFJF0T85h/Gxv5kOmkx6n/R73YccO4An2bKKo/sGTAFg7u2UfSCXEN
	 F+CQPwgNlEM2EkDak3+7YUn0XYUQReUvs9X8KJ//tZ0Iv8H+ZD3XjS1u5clzvw9dcl7hx
	 B0UxH2QBs0xvCwpC4R80i9i2FnsCfv9dMWYFx98FmA+C0i9zHzDdQNAKdao5ic+DYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SmsBG4uH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF37606A334
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF37606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SmsBG4uH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so1735393eec.1
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797996550; x=1798601350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
        b=SmsBG4uHKhtrRmfRsKvPH8xGpKoWDN1Sog4FHiUzp525nhm/Ir8ra4IV7uTyonU3Mp
         5/CFavUUJb/FOlL/xx8oACkuBbutJfuF9X0TN0RoA09PBsO2eQgckxJLv6oiHdDypZTe
         IqgeSNrJoOSjVR76FRuKi2ME4umKxzbepExKd/8rJfQPZEGT37SJYjHknSOOnncSmkUk
         gcCvTynu24DW7TbXVcjKouc/ef5vEHaP8F2aoCrDxWyzWDjvddsjJLQDsshiUcAtsAWs
         X1kxDSr41qyv5vifGy6Zh2zvSJNBUv8rWrcfEw+5KEZdx9eYkRCjhBN3k9QcKLz2rEBr
         0/mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996550; x=1798601350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
        b=oEs8qwBez98BYoogg5A9RKgW4uWLFjrss6b/KA33lwPlepPozKZ8HIp3AZIkpcsms9
         dIPoesAe8otXCu8onVXHmUYR3PSMw6QZYS/4JWvC0Pn4KUB1wZjMdMf8AdH4tMUDPCkf
         ic86x+YLDnZXs6JNFNRHn0K+gs9zdJsKFy5l5GBMK40YowbT7XqrBZ3yBcMbXab3+gOp
         CFjxpVeMjVu/7aFixc3Ofi8IHqSllLN7t6hr1QKpRsfWzlYhDR7v+OYS8+2pMv4m9JMT
         wCptRZ8xm00SERQJr8M51TISBg77jcE9AyQRi3wN7lvks7Rviu+DFhhlDQrvrM1pN+Xz
         gx9g==
X-Gm-Message-State: AB4q+uEPVIYrZ3QwZuDH6OAQjCUbtTxEoSqB0a5tX+Z1e67zcQEzo5Hu
	ux61aChVQh07GIYSp2M+0V6ZxEvpjmL4Ml4xfmfLwXRS386ITLIqlbRw6S7X1eTIE98=
X-Gm-Gg: AZFdTZfqtpx64TRRdwaLihP7koWnQJql8ZQIse8x6VlQBT4T5OEpUY6WAyaKb+0rXhV
	RGfk/UVC3C0HUZPsGtR/B/MBnHjM2jzsfuYMsoCXvRcK3vqV/dDGcADPWG/Ye6m8uNReTSsBoEo
	3dSt3ppONG1y+gqiVc7U0Yop/wA7QQg6LcQmFHn3cZouo79gkggVtCEGjLgkkwoC2sjmZFqhMpW
	IruVK9gzZnGneGFWl1KMdJxv2vcJNKc5Q1dpBKOUmiQtd9qzOMUAE+FsPJUeMdHkBmam3azBmHh
	D+lttuA8BZOvWj1LbFlioceGUdDw9jyXrSBiSmUTM5P93zaVOBBGso5EU7W8ZrSZa/jZHAyJe4k
	5fwpU2X94Lrk0HK9i+BIaDZbyi4AmVjRgsdr+lY5DwrdS41iKsEEQfhXkJbwFlnro1dEZUO/+mb
	uu39BJ97Fc+6t7WjBRw+5HhFkV9MUGudx99ONDo8M4XtA+0T/1+bJvAkF99GYzKHrDH9m6pMAIz
	WTc0GbO22odB151kLwiz3bGoN2FU5/zdOUbRfL0DMKzTJGKlAHQaBMeTUUiUHn76z/4k7jBRuvP
	1Pl59gAtMHIY6zRV/MrjXSTK+ATJy9Q27vD53rkniNilX9Mnikn+uUpVYlAsGR4k6mmDP8hBz5A
	/3ZYcPKgSFVJTWBWvjHobheFMJ7BZPPbe+ArK4qC+6lUxl4KIpsuWBdrr+zTTxF9Jgs6vyfThbE
	mtTNRZRtzdww8hJZHgPQ==
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr3772960eec.31.1797996549679;
        Tue, 22 Dec 2026 19:29:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm37393507eec.28.2026.12.22.19.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:29:09 -0800 (PST)
Message-ID: <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
Date: Tue, 22 Dec 2026 20:29:08 -0700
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
To: w1355457260@gmail.com
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com,
 linux-api@vger.kernel.org, brauner@kernel.org, bpf@vger.kernel.org,
 auxcorelabs@gmail.com
References: <179776880693.62062.447167484027149051@gmail.com>
Subject: Re: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179776880693.62062.447167484027149051@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 04:13:26 -0800, Zixin Wang <w1355457260@gmail.com> wrote:
> Hi everyone,
>
> Thanks to Jens for the feedback on v2.
>
> This is v3 of the RFC. The cBPF admission filters expose a sockaddr
> context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
> fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
> filters cannot see.
>
> v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
> reusing the CONNECT layout. Review identified that omitted msg_name and
> an explicit AF_UNSPEC sockaddr both produced an all-zero context, that
> some protocols interpret the sockaddr family differently, and that SEND
> and SEND_ZC also carry a destination via sqe->addr2/addr_len.
>
> v2 added an extended sockaddr context with ADDR_PRESENT, but also looked
> up the socket family to derive an effective family. That lookup ran at
> submit time while the request file is assigned later at issue time, so
> linked SQEs or fd replacement could make the filter and the operation
> see different sockets. Protocol-specific family guesses could also fail
> open, for example IPv6 UDP vs L2TPv6 AF_UNSPEC or dual-stack SCTP BIND.
>
> v3 drops the socket lookup entirely. The context describes only what
> the request supplied:
>
> - family is the sockaddr family supplied by the user (zero-extended),
>   not an inferred socket or protocol family;
> - flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT and is set whenever
>   addr_len > 0, including addr_len == 1;
> - addr_len records the length of the sockaddr copy used by the request,
>   at most 128 bytes;
> - port and address are populated only for AF_INET (when addr_len covers
>   sockaddr_in) and AF_INET6 (when addr_len covers the 24 bytes through
>   sin6_addr), and are zero otherwise.
>
> This keeps an explicit AF_UNSPEC destination distinct from an omitted
> one. Because AF_UNSPEC can still carry an address that a protocol
> interprets (for example IPv4 bind or L2TPv6 send), filters must reject
> families and layouts they do not understand instead of treating zero
> port/address as a wildcard or connected send. The UAPI comment documents
> this; BIND has no valid address-less form, so filters should reject
> requests with ADDR_PRESENT clear and still reject AF_UNSPEC/unknown
> families when it is set.
>
> The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
> SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
> io_uring_bpf_ctx fields are unchanged.
>
> Known limitations: non-INET families are family-only; AF_UNIX paths and
> similar data are not exposed (unchanged from CONNECT). Because the
> context describes only the request-supplied sockaddr, filters cannot
> restrict SEND, SEND_ZC, SENDMSG, SENDMSG_ZC or BIND by the target
> socket's actual family, type or protocol; SOCKET opcode filters can
> restrict socket creation fields.
>
> The changes were tested in QEMU with updated local liburing tests
> covering SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND, including
> explicit AF_UNSPEC handling and short/long addr_len boundaries. The
> liburing patches are not included in this series.
>
> AI assistance: an AI coding assistant was used to analyze the v1/v2 RFC
> and the review feedback; the changes were modified and validated
> manually.

This looks better. Since we're in the merge window now, a bit too
late to look seriously at this. But it's in my queue to properly
review and test post that.

-- 
Jens Axboe

