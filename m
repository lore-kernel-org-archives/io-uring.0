Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602280;
	b=kxnDVDvsYzIwHtae7ufpt0z+Dd75U4ouw1KmCeBcLKtCSde0f8VT+TwqHEKwPCIPv6Da
	 v0ZCzSNgTLz4FFGZd0r16SKIUjmYscP1pM/XQyzyIbANyofI0pLSn+VUxTPmNSkNO9NC6
	 LI0mNSw+qJZMw8UA/YkEcU5Vd4CVhhel+WVgl6guKxif99buziVJaDbGGyiX5rQx3agoQ
	 P93947oKKATJSh/7XO5wIlKG0pM15T/m7SWRWtIppMFG5d1ojVq8lFjtJ9rohNGw8HwjS
	 JeG5KTZeCXbJjR7aeBaaSGdru/yjv+79G5Ug7ERu8vptjAna5iwZuqjl94QocSPXcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
	b=RJKLi2m2CITAjHjf3QW+esjaRzhCvsX2Owgsf2Xmf3WXt88rBVWNiTaPQXe7XNNNNPse
	 KGvj2owbIOMdy+/sdtKks7xlaSD+vKPTGWlcQnIjFMBxCT2KLCPn2sNWLlN71WSQUwJZv
	 f9OtHLG5/LcWY+EcJ7/1bHiM0SvADCArGCu0+ZY8q6HqQc9FoU9KoUIf4ShE1CUyxgLax
	 0yFSTpTw5UaOT/HDQt1VD+TLhVuiPO5DeJBbJiEt9BnnkeAw/w/9xkGZhM5J3Z2AYl9Rl
	 EqOd0eoyj1K6dFKeoyr9xTcab4CO6GeeApbUVnvp13TSJmL3KoNYNdgBXfWSKvBbFww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zzvXT8a3;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933E4606A331
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933E4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zzvXT8a3
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso2661892c88.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602279; x=1798207079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
        b=zzvXT8a3m6ISHS9byEcT2fehh2Sq1/csgq6SN5hBJ3bpJXDcWNo4gQkiSbHizNO7sF
         zqdHA0wrKhao3Zw9kfnsFcDfnEn2mF/a1bZNXwZqUhhLQBb/P5laoAxyHL6HkBrjplMK
         ZW9BLef4QehqxRJi+ptvVl8d0OrcDMXT24VzrUB6EVm8Zp4spk5O5PrXkqTJEEeQ4RxW
         hrUeWBBkWtYoqeFqdkdTucEx7do2fKOnKyB7ZDEiBGtM36QJY8u671nh6HpVr3sIyYjb
         50We9LvbZXs+05BiSZzxCkbHNfQEZRFfFHTTFMwtxtmmuinWynmZZD9zJFZgEHf4kJvQ
         Hjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602279; x=1798207079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
        b=L15asirWH66RdDBsgCU3bwU/H0CNGzpsRh4iOd0LPdS1yrEaJ8bSLSyPFLdfjVqEaV
         Mifbh44v5qUK5O3hCY+5IEtIa1dtfFgBKy44Fjrjs2WoVR2vFOoCkGmcIkxCkNPGfrDs
         2uM5+aBL1aNUETa+RjKUTMMDzMC0N6d6Fr7R16xcIdzhNSKAFj0Iw/YDD7ImimJnZERE
         Y9UXwbi/+MUngz1v5WYaYBbNyn4RzRdc3qbreYN4I1sb28eDa6dHUMYvhYGXrtPAI++h
         0V5iDGV0YaYY9p4lTv2yAS3YN5CL/J4sEJvQfCoYp1t22BWV77KuqgS6XliILUnJs0uX
         X11A==
X-Gm-Message-State: AB4q+uGZCdD+BinVU5cu+LDNb2bo9BOi26Sh5xHT/akUI8LbzTC0nJm1
	bniu/X8SM4ypbM9Z/HT9I4zsrsT5DHfSUsQdKST4ScE26NNdx+Qvrn85GFQj+H3UfHU=
X-Gm-Gg: AZFdTZe17yFG0jXcgVF/+12flth7dOrQHjBK73/lZ9As1Pb7YFV2mcwbSluAHF1R/30
	qba8JK1rI2w+Sgh5nwWCmmv9P2uW/Ptfh3BC3BbQOPidrCLv1JEiWcnxyy/z/mL6abi1Wp5IC+Q
	ca1bri7vYadRyyqpru/qB6ee8HTo0PMpF0RWRYfImzN3rAsTcU/m2HE/nyNyiJoYqRpPn7XGfMJ
	GUfU55es7d+EcvA8N9B5WW/NwenkOahDnDOa2tkBNZH1OYFSLdmzMzujUShDVugMyUo5rWZ4AcY
	YAqkiKZwzqfUYToOOZhwfQVQYE7ItNzS1POp1Js9R+p4Zksf9rusPq66IeFDp66nszFzkiWzb8L
	Tv+mnrXllKxBcdl5GyZsXNzdrX5wzT3YEPbawihwWudO9g+XJbfW7KP1GXmOy2+W2InEjIABqWz
	VuQZwptY/+yUFhEGY0GzvxnXY013fLEuIKTmKFtHikMugy6gJnWoORiWS1F7ng80yticGotSP4A
	VKb7uqRbm0qyH3U+VoDNqI5xgQu6pZVGYTLfJI0upoDAyowR0A5vJczkL7tuGGXL+da7svDavzC
	/fyvxcWoag/DUYstTSCeR4jCvrXjHblRrzos7Kc7K8h2RwIKALCt7Ij7CX6jq41GnWwiEtWG+Qu
	8yA7VW3PTnd1D9bhLEa8JysYu5t9XXdJu2GnUm2JWViZFswoVGJFzj4nY5mArpIMLcGlbJg==
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr5030215c88.12.1797602278588;
        Fri, 18 Dec 2026 05:57:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm7674738c88.2.2026.12.18.05.57.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:57:58 -0800 (PST)
Message-ID: <5e3a549e-22af-494f-8779-8cc1508fae89@kernel.dk>
Date: Fri, 18 Dec 2026 06:57:57 -0700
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
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
 <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
Subject: Re: [RFC PATCH v2 1/2] io_uring/net: add send sockaddr filter context
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +static u16 io_sockaddr_bpf_family(struct io_kiocb *req, u16 *sock_type)
> +{
[ ... ]
> +	if (req->flags & REQ_F_FIXED_FILE) {
> +		struct io_rsrc_node *node;
> +
> +		node = io_rsrc_node_lookup(&req->ctx->file_table.data,
> +					   req->cqe.fd);
> +		if (!node)
> +			return 0;
[ ... ]
> +	file = fget(req->cqe.fd);
> +	if (!file)
> +		return 0;

The filter runs from io_submit_sqe(), right after prep. The request's
file is resolved later, by io_assign_file() at issue time. So this
looks up whatever sits at that fd or fixed slot when the SQE is
submitted, and that need not be the socket the send ends up using.

With a link it is fully deterministic:

	SOCKET (AF_INET, SOCK_DGRAM, direct slot 0), IOSQE_IO_LINK
	SENDMSG (fixed slot 0), msg_name = { AF_UNSPEC, 127.0.0.1:9001 }

Both SQEs are prepped and filtered before SOCKET runs. Slot 0 is
empty at that point, so sock_family is 0, and:

> +	} else {
> +		family = sock_family ? sock_family : addr_family;
> +	}
> +
> +	if (!family)
> +		return;

the context stays all zeroes, ADDR_PRESENT clear. That is exactly
what a send on a connected socket looks like. When the SENDMSG is
issued, slot 0 holds a UDP/IPv4 socket and udp_sendmsg() takes
AF_UNSPEC as AF_INET.

I tried this with a filter that allows "ADDR_PRESENT clear, or
AF_INET port 9000" on SEND and SENDMSG, as an unprivileged user:

  1. plain fd, UDPv4 socket open at submit
    SENDMSG AF_INET   127.0.0.1:9001 -> res -13
    SENDMSG AF_UNSPEC 127.0.0.1:9001 -> res -13
  2. SOCKET(direct slot 0) linked to SENDMSG on fixed slot 0
    SENDMSG AF_UNSPEC 127.0.0.1:9001 -> res 1
    datagrams received: port 9001 1
  3. SOCKET linked to SEND on the fd number it will get
    SEND    AF_UNSPEC 127.0.0.1:9001 -> res 1
    datagrams received: port 9001 1

Case 3 is the same thing for a normal fd: SOCKET returns the lowest
free fd, so the linked SEND can name it before it exists and fget()
fails at filter time.

A link isn't needed either. Another thread can dup2() over the fd
between submit and issue, or an earlier request can replace the fixed
slot, e.g. swap an unconnected UDP/IPv6 socket (AF_UNSPEC means "no
destination", context left zeroed) for a UDP/IPv4 one. I did not try
those two.

I don't see how this can be fixed while the filter runs before the
file is assigned. It cannot know the socket, so "effective family"
is a guess.

> +		case AF_UNSPEC:
> +			/*
> +			 * UDPv6 treats AF_UNSPEC as no destination (uses the
> +			 * connected peer), while rawv6 uses the sockaddr.
> +			 */
> +			if (sock_type != SOCK_RAW)
> +				return;
> +			family = AF_INET6;
> +			break;

This isn't true for every AF_INET6 SOCK_DGRAM socket, even when the
right socket is looked up. l2tp_ip6_sendmsg() does:

	if (lsa->l2tp_family && lsa->l2tp_family != AF_INET6)
		return -EAFNOSUPPORT;

	daddr = &lsa->l2tp_addr;

so AF_UNSPEC there sends to the address in the sockaddr, and
socket(AF_INET6, SOCK_DGRAM, IPPROTO_L2TP) needs no privilege. Same
filter as above, plain fd, socket open at submit time:

  5. plain fd, L2TP/IPv6 socket (SOCK_DGRAM) open at submit
    SENDMSG AF_INET6  ::1 -> res -13
    SENDMSG AF_UNSPEC ::1 -> res 1
    L2TP packets received on ::1: 1

This is the general problem with the approach. io_uring now carries
a copy of each protocol's sockaddr parsing rules, keyed on sk_family
and sk_type, and the filter fails open whenever that copy is
incomplete or a protocol changes.

I think the context should describe the request and nothing else:
family as supplied in the sockaddr, ADDR_PRESENT, addr_len, and
port/address for AF_INET and AF_INET6 when the length covers them.
No socket lookup. ADDR_PRESENT, which v2 adds, is what was missing
in v1. With it an allow-list filter is safe, since "AF_UNSPEC with
an address" is distinct from "no address" and gets denied like any
other family the filter doesn't know. The UAPI comment has to say
that AF_UNSPEC with ADDR_PRESENT set may still carry a destination.
That also drops the fget() per send and about 90 lines. With the
populate helper reduced to that, all of the cases above are denied
with the same send filter.

> + * flags is a bitmask of IO_URING_BPF_SOCKADDR_F_* values. If
> + * IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT is set, the request carried an
> + * address and addr_len is its length (clamped to 255). If it is not set,
> + * no destination/local address was provided (e.g. SENDMSG without
> + * msg_name) and family, port and address are zero.

With addr_len == 1 the code leaves ADDR_PRESENT clear but sets
family (from the socket) and addr_len. ADDR_PRESENT should be set
whenever addr_len > 0.


-- 
Jens Axboe

