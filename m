Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531692;
	b=WbQqlGgt1zxrorCQ67Vk5EL8g2CQQi2hPaBKsTSDymWITuLllRBoYotqW7qhPZwejcK7
	 ZzX3d95TsoM4vLNx8y/xXRdDRx+BsnqAwxJCLyZlabKdI3f9HVVDXESkSDOi/sLpn/Wxs
	 mV2u2YI3hZIh9rvZIDdfk2bCCc13ZbsKTcIovdRt9TurtmqDeCNN75B7A56e5DQA31AD3
	 0lytyKVHOoYstmHacfWV6LPPRNqSEdkT6M3zNnCd8jGnbOraeuHaLuF5PsphGlRQ47bgz
	 U/PHBqAfvQtl+Gyy5wXmh+1S2sBtfh1D6yLPlF/pJz8sagZBDA0WdNOT9pInJm19wwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=K+o4FtLCNTAPJz30MS8gMPszwrgv5V7GjRy/RragpDE=;
	b=Pa/35AqwaSok1r6NbGMoZ7qQBhbfL0MCbC7jP2woaGmFgSqsqJ2PKqU/usPTYPo7jquA
	 d0HpGtDuzk8OuDErMJr5w2BizwtKKaB9/hWpRpW93eFTJd8lFZKGkt4kQNBk+50MFj9zQ
	 8BX/Tr7ri3Um3r2M2EoIVVyQI/m1aBhDBHn0CZtpwWvUIi5Fny5wFzNUVa3YaRykO1Y2w
	 Yk2m1gId47eMCaE/UZ8sOZ0LdxDxOTU5eTGk5CB8ehipw5cLx2/yqOaEGsyx4cRMgYncU
	 7KRnqSgUwuDECcpt+mZMFrQBef7RtbB41tO72MAd1YLdiwZVGWe4r6dK8ko/oOHRbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xpz155RT;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25EF606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 18:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xpz155RT
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ec031ae62so730110eaf.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 10:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797531685; x=1798136485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+o4FtLCNTAPJz30MS8gMPszwrgv5V7GjRy/RragpDE=;
        b=Xpz155RTzikSs0i7Ks4uCVe1kb0zHYijnDxSV6EHquBvSt4ktJv8TQBnFBk0FHDrCI
         CcFHg9IOFaLnWWf+uZ6VH+3nQLXR9FE6MlSa8JKCD0zFkjRT0kRVS6lHtjzMKYNzN7s3
         eNNtJ1IwJuzH/YDkDTLbzN4GVWRmfy7meB6y/zJiSgL7X40UmKPCN5P2JncdMZo1Fzzu
         CzZ0ZMB7gbmd3DnrARrc/9VmCKuBT6n56ag3POLBqVHH3BnRZXP9fcFQU5wdRGh21sHF
         LJwZ5AcKGhK5oWMSURdVlfa3nBW2S210WOSheo5ki8ux5Q1dH6QEk4tcz5SCWrWGqYpq
         uy2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531685; x=1798136485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K+o4FtLCNTAPJz30MS8gMPszwrgv5V7GjRy/RragpDE=;
        b=af2iDjAVsSd0thS3izE+qoHoX6710qrCbbW12mO5xjgk3vcKXe0diOiWzlfFHoWohJ
         9PFNbXKPzUh78xR9ecTiEGhLuDj1S7aLHT8wR5HYuL/urksiIBtbGa/gL7ZF3cJFq2Fj
         EeGOVK0KSXqApUQhT2Hk6WlwXAwcFiyLxG3QbMzP3mKczOHdEpwoTl3ns87J9OsnoBn9
         RsC1PXp9M4KeoU1506wV0yoF83MMThmacxj8YOLAML7JxXL45GK5ZoCwUtpvHKh35qME
         lGwdnmEaY0vJum/hGfIAEK88DCa5w+pJ8OU/D6hsHV7IJlLIwGTl9c3rJTM+MQgbZfPd
         0ZIw==
X-Gm-Message-State: AB4q+uEP+JLR7nKGd2ZEU/ac7wBMOyrJPD7HUHxcKDRdJSwgn8TuGLtu
	MrckBrUkbKKZ/jOyXuXeQosied7CrMDpxSz2VV3sZmLoWHxZO6DmUwMiPqgwYh6hrd0=
X-Gm-Gg: AZFdTZcmE5T1FLGAMw3NL6+ID94r05xX+1HQtGMgUfPeC72ZGPo06pCPypjBLiwOcsS
	yxJqjn9gx+Ch3/CrW3rDEyBwUMghstGIMEtS5MdPVsIJZZ8Eq76pZAYeAdjYxMTJ32lZKRYYc0l
	ASbbImPAPR9e0Lycsy6mh2c+X7mxgQOZU0KSQ58eot9ol+fmuRbLbH01LbcNKgCBe5m31KvjHJf
	Q0RvKy76ggrmuvClCUozChbq6dViTtkBBERJkU4nNCMELXuKFBEcfAtH7S+HfYRI5mE23zTWEbG
	5i9797URUyrDqUmDUJLVh0KLxF18M43/23eKZUKDhinSqm3ja769IXeb1C87CT+V+SQbGlBu/XZ
	9NBG7S60shwo2pKQuKr/rxutuRU5UCeKweqEc74QyxRwBq/KvyYLvfvxO7UGwZZ5h+HVIONp4i0
	J2DPlnqEdTFrb9ovEQK5h/TRROdDN+72pkgtmaJswz/HG2L+9PVWNRsBPcU52m4GJfwpu6TtnQd
	SxiLUIcCJj6T+Iszfhmn9FCLU/odcJVIJv2CdafJI73s/F4Ca6fL9FtKQH6IccJ94fvzhdLZ60Y
	hbpBT9RZaV8Up/+BFvF361zB59Knyfg6tluhjHIlDCmjbxNQzcdHvDirjYhWtcL6w51SaQOOzp4
	dYuArKfdAgmXzdpKwhlvpZ6vuIxW+S79ptuDWWYB/nujDJAEwcUn/bCjM9Ee5ptI+z1V+
X-Received: by 2002:a05:6820:c712:b0:728:f2bc:2c5b with SMTP id 006d021491bc7-728f2bc2e0bmr453755eaf.7.1797531684878;
        Thu, 17 Dec 2026 10:21:24 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm8681943eaf.9.2026.12.17.10.21.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:21:23 -0800 (PST)
Message-ID: <a90a3ad8-8e50-4af4-8a17-da4cfde9eba5@kernel.dk>
Date: Thu, 17 Dec 2026 11:21:22 -0700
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
To: samridh@modal.com
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com, krisman@suse.de,
 metze@samba.org, stable@vger.kernel.org
References: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com>
Subject: Re: [PATCH] io_uring/net: don't retry MSG_WAITALL receives on
 SOCK_SEQPACKET
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied on its stated base d14d00a5fea1 (linus/master as of 7.4-rc6);
it also applies cleanly to axboe/for-next. io_uring/ builds clean, and
so does a full bzImage. Verdict: has issues - the fix is right for the
record based SEQPACKET families, but it also changes AF_ALG, which is
SOCK_SEQPACKET and has no records.

[PATCH] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

I ran base and patched kernels (config-7.2 + lockdep, plus SCTP and
AF_ALG) in a VM with the attached seqpacket-waitall.c. Output is in
the attached out-base.txt and out-patched.txt. The claims in the
commit message hold for AF_UNIX and SCTP SOCK_SEQPACKET, for RECV and
RECVMSG, inline and IOSQE_ASYNC:

  queued, 120 byte buffer   base                 patched  recvmsg(2)
  50 + 100                  120 (50 A + 70 B)    50       50
  50 + 70                   120, link runs       50       50
  50                        never completes      50       50

On the patched kernel the short receive fails the link in all three
cases. TCP MSG_WAITALL still collects across two sends. No splats.

This is also what io_uring did before 7ba89d2af17a: a short
MSG_WAITALL receive was returned short with the link failed, for any
socket type. So for these families the patch puts back the 5.17
behaviour, and the Fixes: tag is the right commit.

> +/*
> + * A SOCK_SEQPACKET receive returns at most one record, even with
> + * MSG_WAITALL. Don't retry a short one, or the next record gets appended.
> + */
> +static bool io_net_recv_retry(struct socket *sock, int flags)
> +{
> +	if (!(flags & MSG_WAITALL))
> +		return false;
> +	return sock->type == SOCK_STREAM;
> +}

This isn't true for AF_ALG. Its op sockets are SOCK_SEQPACKET
(alg_create() takes nothing else, and SO_TYPE on the accept()ed
socket says 5), but skcipher and aead receives are a byte stream with
no record boundaries. A blocking recv(2) there loops in
skcipher_recvmsg() until the buffer is full, waiting in
af_alg_wait_for_data() while the sender has MSG_MORE set. io_uring
issues the receive with MSG_DONTWAIT, so it comes back short, and the
MSG_WAITALL retry is what made up the difference.

Tested with ecb(aes): 4096 bytes sent with MSG_MORE, an 8192 byte
MSG_WAITALL receive, another 4096 bytes sent 100ms later:

                            base             patched
  recv(2), blocking         8192             8192
  IORING_OP_RECV            8192, link runs  4096, link fails
  IORING_OP_RECVMSG         8192, link runs  4096, link fails
  IORING_OP_RECV, ASYNC     8192, link runs  4096, link fails

So the patch makes io_uring differ from recv(2) on AF_ALG, where
today they agree, and it would do so in stable too. It answers the
question below the --- in the patch ("Does anything rely on SEQPACKET
records being joined?"): nothing relies on records being joined, but
AF_ALG can rely on the retry. I don't know of an application that
does this, it needs io_uring + AF_ALG + MSG_WAITALL + a receive
larger than what's queued. Not counting AF_ALG, I found no
SOCK_SEQPACKET family in the tree where a receive spans records.

If AF_ALG should keep working, the check needs to say which sockets
have record boundaries rather than go by sock->type alone, for
example by keeping the retry for sk_family == AF_ALG. I didn't find
a generic flag for it: MSG_EOR in msg_flags doesn't work, AF_UNIX
SEQPACKET returns msg_flags 0 for a whole record. The planned follow
up for SCTP SOCK_STREAM (records on a SOCK_STREAM socket) has the
same shape in the other direction, so sock->type is the wrong key
both ways.

Is AF_ALG with MSG_WAITALL something you care to keep working here,
or is going back to the pre-5.18 short receive fine for it?

Smaller points:

- Efficiency: the new helper only runs after a short receive with
  ret > 0, so nothing is added to the normal completion path.

- The commit message says sends keep io_net_retry() because of
  kcm_sendmsg(). I didn't test KCM (neither did the author); sends
  aren't changed by the patch either way.

- The Signed-off-by is a single name, "Samridh <samridh@modal.com>".
  It's a company address rather than a handle, but it may be worth
  asking for the full name.

- The liburing test mentioned below the --- should be sent along with
  this.

- I couldn't read the lore link to the 2022 thread from r7625 (bot
  challenge), so the summary of what Pavel and you said there is
  unchecked.

Attachments:
  seqpacket-waitall.c  test used above (static, links liburing.a)
  out-base.txt         its output on d14d00a5fea1
  out-patched.txt      its output with the patch applied


-- 
Jens Axboe

