Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602290;
	b=5POMAUkoBX+e7rbilt0FLYgiBEpGiT0Xra57ID9OHwWVGDzRsWgxx27rrfKF0I/cbALC
	 Ny6nZl5A3C5Cc2VqPKUkJyPhXscwD1TOUk2dLtn5+O49Vl4mZbM2o7g4annscEWfkVEX2
	 cYtwP+BLkLS4q6rrk1UI0vfbXK6sbq/iMlL40S0ltuuCWZkjAcWyb9O3ATi6BDrjtiM97
	 o7yRIEG/VYPKHNPxgrcgsEqILYstwJHv9vua4TqdKRlp3GyAgIscRtLkQpYRQA92FTvjV
	 s0O6WlZN8eaEi2DBCwcIF6x0zOnRnmEKunrs28Uwno5UmLWVYOtoEVyz6oh3qRV8Jsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
	b=KjtuqARSFa4HKQbNyXU95y65fcTSvkYWy7OlhWhK/q3ehYYlCBFZ0UqdpWwjIsYauP5z
	 +HNE8upeM4X5HOR+2GVZDuOOM/4tVPXI2QWOoiifSnAw1+sx45EFIwVI15VkFOjtehTle
	 oTjXmEGNUpFHBSHVffyD1qKP521zxGAnnDaF/WA5pl4yl0KnKVDnAE0TIUuWT/Qe1bCoh
	 CdKj9ayDblUZgLE4MQYVwUk1hxhe+Z4fm0XdMj6gcyeYt7cHi4PnzKt4hsf6qKSAe9CVf
	 5gVWd7flM5x0h3ixp/u8oOdvvJv2ZwLO4gFIm0WEo7OQePvXhzezYKTF5G2bj1lcMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VsFweNhS;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8125A606A338
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8125A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VsFweNhS
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a43c0b706so2964630eec.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 05:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602290; x=1798207090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
        b=VsFweNhSqfrOGNstAP7nu76TiT2PsiU0LyYmG9jzRtbiXDbDP8JSF355FNwZc1rJIN
         ESziv53nK5N6nvxaZDWceePfHqpHgPe74UJQxLtkQWsQMNd9z3YK2mUckZwsKzetuUNb
         2CaAZHxcWBGFGJ4534d0PdqY0j8IWdtQhKfd6et7O7Km09vNGCwh/lYwNbTGGEwOm1DW
         y1TxB1QSA278M1YLlqD+kwI5ctDq9eJU22RhHk7sI5XpasGR2007n4sx4U6z3R6BKs4G
         ASLQjOQT6J7C4OUQ6zQh7rFXueZqmQyQWgRfqSe5ivlKWI0qq9P5VpvTlcP9mbA0z4PZ
         fDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602290; x=1798207090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
        b=OSe6duMhHL3YLCD2EA9IUCa9COiu4yH+wJJmJs+fYbk/IqJNjVp+QOKBBpBQYAFMFe
         32QPjT5T0faCs3/TJISrhLVi00RL/fgDawFLRsMh7xb8mLQ7q4iO8jc328WIBJeMXApo
         ug8+ywWZNj+9LTAhXXqQ4CDyJqzejjVH5J80v+SUfxCd4hhAgkjZaeS4KzDXQG/QN8lf
         str9ci4X68yOFZJmESEbekABGU90eABkjmmxmkAVIa1+ass9rWtdQHDkHnZTi58zrKMz
         BDk1AyZUqNrdm4hWnBHwyq1hu54Gemdf/M2C1ssySdD2oAMoXOTa7cFF/p+OQKBGNHPA
         ICqQ==
X-Gm-Message-State: AB4q+uEMlme1y2BMFyj6Qw4hFBLJ3fTsAcSxUVfDXa1adplFb7u1rQQJ
	HxzoFBIXAKtSA08CnG2O3kvz3N/4Y14HlYX6Jx27QWCUHuFIGFgGxfOyTRgbPuGI4JM=
X-Gm-Gg: AZFdTZc4QzrdmBUpRIxh77Cv8rh24onWtWTVqldMt/0U32uRx2/WU/uLkRxzu9dup9e
	VB1pqNY0200cKrheLzi1WgpTCEaObqpvujPah5cmypEbi/EmhKpu1bZ63+Y5Sv05HLfY/cpxTGR
	r+u/jbdM202T99lO7sMm5w9budYttzAeBMCD4i4gENCtjBwNIq2Uc+I8lIN8XIGiIb9Bw7N3zMd
	+hrMFoMDkI+fjgmEEYI+vPMH0FIrzZoT85ef9cF6aMqOpMFTKtyqMLzTI6shwnuy7m+QfwG2+OH
	F7YPl8hu3i740AQz2z5UwEp73YRCZSdN8UuHppA9+cL2Ca/CvttDZh5MMIxj2oZ8tSNWcx5clLI
	X1bObFxBkXWSgxkQ7xf+tZQX4o5Zbm4+j/+zqhnFtWuAV17QQhKcDIIraCSezlY+q4dOWyw9Us2
	jvGFAjxnYq7lSpWQP3sac9ZzvZo5W7Kvx/avAoidXxWVGqAnBz1+Nj8OJER/EaqC08wEr02Md/f
	Lwm8CpU2Ajn7VyC8ttE0jaygA7tnore5K3Syb0m3tcgX4K0lbziHTWKxIh3WRRIdGn+F28Udx88
	iisDtxUxXO0mmB4dRdKeXrOIG+RUwjT/e6ewu4l3ted0ITPUseALtdBmJuRj5hifSW4uODETu3T
	lsGT6Gjkt2gDpfHxqEVT4LtlpuJeYTdgpNa5Bwb/Maspf4lYVbPCkbrEqKKJo2elAl/yg7Q==
X-Received: by 2002:a05:693c:8806:20b0:369:5583:bf4c with SMTP id 5a478bee46e88-38a7263a526mr4994515eec.28.1797602289455;
        Fri, 18 Dec 2026 05:58:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm23378905eec.19.2026.12.18.05.58.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:58:09 -0800 (PST)
Message-ID: <6f9827e1-9845-4dc0-9d6d-9b95d516a402@kernel.dk>
Date: Fri, 18 Dec 2026 06:58:08 -0700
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
 <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
Subject: Re: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND address
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss = req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true);
> +}

The socket's family is looked up when the SQE is submitted, in
io_sockaddr_bpf_family() from patch 1. The file BIND operates on is
only resolved at issue time, by io_assign_file(). The two need not
be the same socket, and there may be no socket yet at submit time:

	SOCKET (AF_INET, SOCK_STREAM, direct slot 1), IOSQE_IO_LINK
	BIND (fixed slot 1), addr = { AF_UNSPEC, 0.0.0.0:9002 }

Both SQEs are filtered before SOCKET runs. Slot 1 is empty then, so
sock_family is 0, the is_bind branch falls back to the sockaddr's
family, which is also 0, and the context is left all zeroes. At
issue time __inet_bind() accepts AF_UNSPEC with INADDR_ANY and binds
the port. With a BIND filter that denies port 9002:

  4. BIND, TCPv4 socket
    plain fd:  BIND AF_UNSPEC 0.0.0.0:9002 -> res -13
    SOCKET(direct) linked to BIND AF_UNSPEC 0.0.0.0:9002 -> res 0,
    bound port 9002

So the commit message's claim that the port is exposed "even when
the user supplies AF_UNSPEC" only holds if the fd already refers to
the final socket when the SQE is submitted. A BIND filter can defend
itself by denying requests without ADDR_PRESENT, as BIND always has
an address, but the UAPI comment promises the effective family and
nothing tells the filter author to do that.

As for the send opcodes, I'd drop the socket lookup and report the
sockaddr as the application supplied it, with ADDR_PRESENT and
addr_len. Then document that AF_UNSPEC (or any family the filter
doesn't expect) must be denied rather than read as "port 0". The
filter cannot know the socket before the file is assigned.


-- 
Jens Axboe

