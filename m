Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318252;
	b=iJ/P72bmInCktpzl4IXDYP+kXBjrUqSWmTpm4b4V3hlEo0rdK7wdBei01+l6NlAJe5o8
	 qjX8WfoeKWeTptznHjNUkVOB+IMTdgE7QAjNZ9acpmP2Sa+Bhw5iCkytAjwJcPHGtYTtz
	 0zLgkN/CAdISwGf9Brk7g3dUa7rhFhoc3stVEPdWlW5LoAo7rBHdVdW/a/t6s8tlvwlN6
	 2SS966UWgoqrTqWuRHWz5dmloRt+PJKCeXtRTsbwbttTlB7bIKG+pFshQ+2GTvTMB48mu
	 zGBCjJNHiAc75DSu8sETERc4Keak/qus2EG7Uhu2M7KgoauluEb+bPgzb7NMtSlqPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318252;
	h=DMARC-Filter:DKIM-Signature:Subject:Mime-Version:X-Original-From:
	 Content-Type:X-Lms-Return-Path:From:References:Date:
	 Content-Transfer-Encoding:In-Reply-To:To:Cc:Message-Id:User-Agent;
	bh=LhwNj1Yw6HbbHj6388Mee8p1lBgBtRMdZMatMHUHXts=;
	b=CHbYceag/O2EPuvF440PuPwpa1CRaiKsFHpCs3DcajWcbFSVOYKi79P7Vegbjdy4aW8t
	 V8WJ15USbX4LTe3K/8EgpYAb5U30+GjgHLO8vfKTeIkpYCIOpxALEynxJvVLRrtGupOjK
	 ywmDk6D6bxqcEFmrHB1NWrzv59wEP8Oit2KLM83524acmoWybl1ObBLbV8znhnkJpPcVl
	 atXGEGBLssc/3WZetObIuGqRgXNa2yF5Ttsd6Itg+5HCnVOEUUNoTGdbG9Kx2/pk/abXP
	 5LM/SWL2DPhzjZFpchj2Ucp0bMxzLYA8klg+KnUNV16Zc1O1u82FEdAtA0rs6HHUm4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GsE+xsYP;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B74F606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 07:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B74F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GsE+xsYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797318246; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=LhwNj1Yw6HbbHj6388Mee8p1lBgBtRMdZMatMHUHXts=;
 b=GsE+xsYPUoLRqqHH7quRZbTxC8EdlrWJb8GujiA5vFwg4rUlX6Rbfnx8H4/p14JphivTUf
 PC+tmudwhyHqKIq5i1BTC0TgoWEJx2VZand4B2RwRilA3uqsFbp9j7K5Hwft4yYaWiLtjT
 NUcaOJnQ1U3rLbCODefpZQOYlUPJIoPcfPRxpPx6V5FqFcWfbhO2K6og7ZJGUs16MqIe4n
 4OgjguzqyS9Lv1Lb7d3IMY9N/xFDXnzoIwv9HIi3SK0CHRNv7Pn/lnPshoq6/a621WBxn2
 +uUeldFLOlMVKqokCXLlAmVjbcgLaUjZgn7DgJJpRofLUDdJzVKTCnaKMVC7Uw==
Subject: Re: [PATCH 1/2] io_uring/sqpoll: stop SQE submission during teardown
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b20e664+738466+vger.kernel.org+zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
References: <20261210160535.54513-1-zhaogongyi@bytedance.com> <20261210160535.54513-2-zhaogongyi@bytedance.com> <5342e532-9935-4106-b8e7-b39e69fa1a0d@kernel.dk> <26e8f0fc-d07b-4012-a33f-8b6b0251fcc6@bytedance.com> <2c294f35-c40a-4a2b-a4fa-2735dad26905@kernel.dk>
Date: Tue, 15 Dec 2026 15:03:52 +0800
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <2c294f35-c40a-4a2b-a4fa-2735dad26905@kernel.dk>
To: "Jens Axboe" <axboe@kernel.dk>
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Message-Id: <272d461a-7f50-4a66-8c56-38921af61952@bytedance.com>
User-Agent: Mozilla Thunderbird

Hi Jens,

On 12/14/26 10:09 PM, Jens Axboe wrote:
> That's a lot of LLM word salad again. I'm guessing you wrote none of
> this, it's just copy-pasted from whatever you fed it that I replied
> with?
>=20
> Let's try this again, answer the question as originally asked. And none
> of this LLM bs, answer in your own words, getting a little tired of
> these stupid games. You're wasting my time.

I'm sorry for the noise. It turns out the problem this patch was fixing
is a KASAN artifact: with KASAN off, the same reproducer doesn't
reproduce it. Using a probe, I measured the non-KASAN kernel at ~3s for
that path =E2=80=94 and even that requires:

- a 32768-entry SQ ring (normal apps use tens to hundreds);
- continuous IOSQE_IO_DRAIN keeping the defer slow path active;
- 6 processes feeding it.

With KASAN on it reaches 70+s, which is the only case this patch
improves. Since it doesn't matter on a non-KASAN kernel, the fix has
no real value in practice =E2=80=94 so please disregard this patch.

For what it's worth, I did run A/B validation on the patches I
submitted; I'll be more careful with hung-task issues going forward.

Thanks,
Gongyi
