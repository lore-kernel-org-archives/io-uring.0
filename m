Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830038;
	b=kT30Zjb58WVbPEMYT6yQnSc0VvaCSPWPpiDDDk1zXozXt5O8tPdXwezPTCSBgMRYgxUC
	 +3U00PQ6JQ8YHYuSad9KjWMeXBpyRPrYAOksNwBWW+5mPgLMGYovbAxkLNt3/sCDQtl+E
	 6arazpAXtUz+C5vZIGf/ta16rjZUZdyDeR2VsR8qcew/iCr0wojO8aK8FVomP0giaxNYV
	 /FE7E/R3AQugU9Q3z2Xx49BrhepTNPNvOgGfIGe1Ttb88CUQ0F2IaVe7WnufMty4MspQA
	 /d2Mp7gDZrnLLFyfdlfKy6qpWrTpFy7fAAqmbBj/r1jW7FPbc2ZmwfW4bCnu8M7sdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
	b=vF9ZasFqeke+20ev5KvB6M/g3kKbsZ9hqtxGyc4q7x2BZxSyXdV6S7t6WWC/OWIuRtJG
	 q8leS7hE416EDEdgiR+wPSRSWKOwmF9cjyp0mf+UbZSBrKBChR2StwIUWwoIp0/F31gV1
	 s6lZ/Z++LT9ybfXNtrWwZqBsn7dUbNywFqDyeRPGyJfF+WmTGCTAS0WRC5AKWyuAPeTE4
	 7vkn5HSQsqwzm8qAixx0XCg56i3l9FRzUGG7wT+mKNqy2DzdVZw+qA5cWze6TJ5FMIi9Y
	 TPrL0euG8RB8OQZ8yoaNisJmiDCONgzoC4UwbChDS8XMd/7MIqVAEwlvblf2Vh8vVag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PKrO4CT4;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCF8606A69C
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCF8606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PKrO4CT4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so930610c88.0
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 07:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796830037; x=1797434837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
        b=PKrO4CT4D+J+9guhp/et4kOL9JroglNn+dsAAY/MoY7TZGNGlqZD/BlB0qmMtNor5J
         btn37T1Gu3BYYmht1swiyDxSC8Op0KmnUr1tNSd/3P3DkUsrXsQqAbGmxwMYJxEMdRAN
         KiMQGk8LYxHtVJEQxEmtj7hXTSlQnLJFvWiVTKQIToYebcbxU4UFxME8wtLZ+bwAV5fg
         lTQ88wphu5Yb85hP3137qdHg4bQG5jyscN8iAl4GGn/oY8/w90BdKr9AU7/W0X7Ysxoj
         dIprkM34p0coM1F+BF3lbHENsPsjkFRlyQsP0nHsNuoOnR9BwpNEZCwD7rmUvxSm38jj
         PSdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830037; x=1797434837;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
        b=HpLHIYJ2J3868H63s3RgiPFlfYqV2HssNDGyCX/ipM/k4ssw6TP30LMvu3d1PI72yz
         WXj8dzdM8eWF0/IgUkRsIal3LACNm3NL2p1+42hQTt0hZYMWQcrM2Z2JwXKC6OvfEuS4
         /EbJkXZViPeptkSb4yC8uIYR9PigHxDB8ZfDsWDFfqfCZQZsQxmUylaYotiHMioTZKvr
         rFuwsj8jCq63vJId4oCMz2l793UbNPHNASl5Yuamhm1lliXOGZeM+MYodlNPO/WC3W9x
         UFIJf3wF79k4EKhEOuwQLYGz8ajaDt+IBug+vd+1OWnpyIMfGpygCOhc2x7mvsWxcmcr
         GerA==
X-Forwarded-Encrypted: i=1; AL+hErHB5y5gIgnLiYLWSBsnLbjIwIO0WJqBWNsDR44JJGjwk9FgcbSQtrDumQ8UWTO8e2wex3Rhw1x3bA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8dDMJrT6A/2KGpv4LbRmWmGKnvyUXO9kNlaXOVTxqG5BM4tF2L
	WCa4/e6a+p+dibGtJVs/Xd1Aw07YWJLeUZym0N3RQBtjC00USV4RsgbAEpPWwNqQ408=
X-Gm-Gg: AZFdTZeAAYKNDBHCqSuRa4MC4YvvlBDA/YzvU9paPsaFm5dPK7o0et8/0TfcsBZAxEg
	Qoi38l3MyIjkIHU8vdeLIdKISiHEyLXBBcl6TymfAu+l41cm5bD07rq6tMayHZm/CFd1kY9Pya+
	GbbJmYMfnFENGSO1bFg2u/q6mMWXlYEzZ0zhWHhXB+HhnsrXMYKFYTlp/YGzEHrPs2CE1Qq9s74
	s8SlRpRdADxdzaXGLkv7PHdnEEZyg3yTul3pZVONmM3v5PwFhXrAtkqYW3eVK3rz7pncxAxhEhM
	+eUDNeyeiUXbl24wt/mBHZ0JZN7MvqLT0Gd4UkD/hOwEtgcmERiMAnRezJcMaOQgVutGuu0l2zW
	/sZT1sRbXsYlMCUa+zhGqX1SAtvzAliXElAtRqgo965goXJpx/Nq6UHakSUpMPNjx/0TCE+/TLh
	GQnyouSJB9r/T2Q4QCtdaeyAo37EgxDDYwhYSpslGHnG0SYRvdvdjmn3Eqp6PGqC3m+6vVt1upN
	oLL1tz0G4EiLhMA0pKvfFmL7pOaHX76lIg2P9IitKB7KjltEo/E+GekxERhLMubIe+RBjtWsZ4G
	v38btv9wLmORVeMzhabEqWU10eDbLGnYZA4yw5GZerWm9pBaUeLozGpk+jEb6XiYQ3DC/gL6+4y
	O+Fsrt2USujJrzPOvvPpuSwMzN9A5HNsTcLDBE+5f8gYYfxfp
X-Received: by 2002:a05:701a:ca01:b0:1a3:8d5f:6f93 with SMTP id a92af1059eb24-1b5fe88865cmr2651587c88.17.1796830036631;
        Wed, 09 Dec 2026 07:27:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm8855956c88.6.2026.12.09.07.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:27:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Jingyi Sun <1045704958@qq.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
References: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
Subject: Re: [PATCH] io_uring/napi: use ktime_get() to avoid 32-bit
 overflow in busy polling
Message-Id: <179683003452.12440.11125551482098684014.b4-ty@b4>
Date: Wed, 09 Dec 2026 08:27:14 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 20:55:21 +0800, Jingyi Sun wrote:
> In io_uring/napi.c, net_to_ktime() converts the unsigned long value
> returned by busy_loop_current_time() back into a ktime_t via:
> 
>     return ns_to_ktime(t << 10);
> 
> On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
> truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
> (~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
> absolute 64-bit deadline:
> 
> [...]

Applied, thanks!

[1/1] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
      commit: b81ab8976999e0a3f5e6cedf533be42327c733c9

Best regards,
-- 
Jens Axboe



