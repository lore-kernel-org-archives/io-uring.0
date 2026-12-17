Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515283;
	b=ZUV2U78pqDkuSIIZF1sbYsHRQdv0j7p8nTdqKgF8K6gzLO7UuoDqK7saOpEUIHZjbMRO
	 wlK0KDySB3tRmr+qmch4SjjzcmekoEa0/zJuQOtz18B+gQkr5EA2o/kRO8U+5LWXOx5ZR
	 FZ0BX253p3/36E1nM26OV8+kLCMe9XC3JeEi9drOfYRzcq6/t5iyEo/MLnVTiukzqp7ad
	 Uvj8NgNmzObTTMQ8aGNDAal7cpTLNgFo089Ht0g5/AjKZZ3xs+03YbGEutADXlQ+1sq5y
	 oOjBr+Vve5O2MLhBur5uTJtOD6jUaabYIizJdcpUJWxLbqSBch+P7ed+B42nyao/I+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3CyivkrEWhPQYEm1M9MzXwI6mL86kQ3ibsaBaCw+63E=;
	b=hsZp3YdEJG3x8CsABW3bYvBjOkNjt6rs+M+su1vF4TYjr81ZRTjy0QtS2S38j0yuvn93
	 xInSKnLp6lNmoVwlygaKqpIjpgSMxyPeQIh49UPdFC1wJ6KEWZU0Gkc0s04pmlZSNBHW9
	 Tj/9UNpzPCHIZXlmlTPfjpAGRf+C7S3Nked5WvvZddvYr0h5TTiqHCEfZFlDd84wFJ48R
	 ZqnDs1vDwbPsyFcNbKIxaHeOrmXAucRu5J8QFLbZz/YD5YlQ7SWKXDaHA5cLnsRBL+7X1
	 83/AXz69lwJiaK44tvdBV7cc2MGMY3rTQkxa4+LhVrzdaL5lbbPBisBN5XrviUWlKCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ki5floDo;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DBD606A32E
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DBD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ki5floDo
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so2004701eec.1
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 05:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797515281; x=1798120081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CyivkrEWhPQYEm1M9MzXwI6mL86kQ3ibsaBaCw+63E=;
        b=ki5floDoLoRYBnlmvuTJn1yutX2Cc3tU1UfzU6BAw8YKrgqcR9IhbkaOQdqoBsPZ/9
         9Po7JSInp+VrOndflLyRP+EskI5sNCqLKrSMNZBbdKtNu3/V0k2rdJkfRA4Gz/t+mwXg
         Xkly74rmfUXNbfd+GUWksJy1s0M49ZuKL8aLkc3IG4xwDdnUnojEvBOWVp/OfLi9kRfZ
         l97l8QH/KFTMT/NTvzGNE4cGzWd52uZWgMY3v7KcxVmx1SOcPuXQyHyi2mCRU42mF7Jw
         R2DuC6nwxRREdoOCFlKaWN6uUBx/SphqOVrEnti7EjK8H5ASZ9ROl09GjfG6/FpjacIe
         kz5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515281; x=1798120081;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CyivkrEWhPQYEm1M9MzXwI6mL86kQ3ibsaBaCw+63E=;
        b=2zrQI86IprsvtKK5zz7dSPIYoAyyA+DFi7u324ocYOpWwGttb0RfMEbvX2OhqtWcf4
         Fk6I7/CZRIqMhv3B22Mcg30UZEuP+7byTxXIWYK7EphxApfrZZmY9gRlRkevvoAMgmOT
         2u8sq8Mq1cqXqoKWjWTSJFKl62zaX/VQuun/WiDVgLZxaDN3UFDm2/LFVBwq6cso1fqB
         0w8h9AiM58Ak2oXUXaApvOa1pWQBpjQyoAfWuBHc5UBWxroHZ3ws8A53IKCJVHQuxWYg
         HViZv2/XD2r7AZhL7+P3f/ynP+WhF3zwT+ha8MJ4zKK+2vnCa55K9tJ3QxWLcZhfyt5F
         ATYQ==
X-Forwarded-Encrypted: i=1; AL+hErE67zwl5xJLn+YNnhfJYvMlQza8BTCaEvMSsJ4JZDFbBoaCewRAcvRwOchcUq3bws+HYTTjz3WgqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwnxXFYTcZRdJei+sji+pk8KyPM0fWFIcqmcmRk2fabWKIFR15
	AXxnk/lEha+mL2x1kZtjG4XX1Y3hfSyhZpiSMxzfwiy/ytHgHOELRX6rWmKMcibrmpo=
X-Gm-Gg: AZFdTZeSsifiQ+0xRwyZq5/THz1HAZ1Lbs1MAKyHEovrMGH5G1c2NrFZuFNAB0IfWU3
	6bqhMXpxb8+3qlCpLzAExZ8Bi+Om6x+xvcwx5RRqKNcVQyTy0QA/yWippSeu9pm2cgVyII30tZF
	85coj1J9lYgmpa8gZAJod+mVToISpfG+gzdDpqwErrLHUqHjW6K4dAyOstIZELsDdrf9hEyGvJ7
	pcmjzZaSjhZzxXt8o9+0MTXz0C2uzG7+Sscbku8FeQ0QGggsfNT7iAXNVDp1QuFBjfQicUtUQ9s
	S1IO0Ma00BCPdJ+U4njbc2bc75k+jN9uFiZGcw6nEva0TJrFyipDTCU70kadxaQwbFbqGMtGCp7
	C0g7JEkKAt4kxYYvGrGGC0xIUqrkvx+y9+dL83DfONIm5l1ieV7XHZx6dgCd1m1Sezw9pfPQQ0J
	SYgZ0p8BSm1X3E7AJqG/Q8S8QWc3rqQqoY8OZ7EvgWOQuCGSh4mdXn+YVCgjCdEBCAbVnuFwciw
	w+jl19scwYtlMJb7Xx9SrKWgmz2gN9HGDXl8UeLpUV+TsnymUDFmTwAOj2u+3W4GZHW0Uo4ROs8
	m5B23rp1R7jq7/7Hcny1TUH+pswBOrF4NX35AGuIkRdevGXUQ3n4EzbsAfpm5iMqcsAqrIHaewO
	Au2xrn2bvaEc7F+MuWrKSJDrIW8/zfrgkYkXNvVEc4z11PTXhPwyT08FpF7JDMupqzZ8CcQ==
X-Received: by 2002:a05:7300:f690:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38a721e81afmr2183020eec.2.1797515281233;
        Thu, 17 Dec 2026 05:48:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm12218991eec.21.2026.12.17.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:48:00 -0800 (PST)
Message-ID: <986cb7ea-3e7b-4a8a-a4b1-7191b5320bef@kernel.dk>
Date: Thu, 17 Dec 2026 06:47:59 -0700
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
Subject: Re: [PATCH 2/2] io_uring/napi: add IRQ suspension support
To: Martin Karsten <mkarsten@uwaterloo.ca>
Cc: alireza.salamat@uwaterloo.ca, joe@dama.to, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216230003.65545-1-mkarsten@uwaterloo.ca>
 <20261216230003.65545-3-mkarsten@uwaterloo.ca>
 <3451a250-fa00-46e6-b7d7-0de75172c93e@kernel.dk>
 <ac9dfed3-62e0-4b17-904a-63cbb8aafb0c@uwaterloo.ca>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ac9dfed3-62e0-4b17-904a-63cbb8aafb0c@uwaterloo.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 6:38 AM, Martin Karsten wrote:
> On 2026-12-16 19:44, Jens Axboe wrote:
>> What follows below is an LLM review of the patch.
> 
> Thanks for the review!
> 
>> 1) Can this keep a NAPI instance suspended forever? (reproduced)
> 
> Yes, I agree this is a problem. We're currently testing with the
> suggested fix and this looks good. Once we confirm, we can post v2.
> 
> Two quick questions - sorry, they might be documented somewhere, but I
> couldn't find it:
> 
> - Is there a 48-hour reposting rule similar to the netdev list?

Nope, you can re-post it now, we don't need 1-2d before a repost. I only
tell people to throttle if they insta-post a new patch right after a
single review, eg v2 goes out 30 min after v1. Don't do that, but you're
already way beyond that.

> - Should we credit the AI contribution and how?

Not necessary to credit a clanker.

>> This isn't a bug, but this returns true whether or not any NAPI has
>> irq_suspend_timeout set, so every sleeping wait on a prefer_busy_poll
>> ring now goes around the wait loop twice (re-arm, task_work, check_cq)
>> and walks the list with a napi_by_id() per entry, also for existing
>> users that have nothing to resume. Could it be skipped when nothing
>> was suspended, e.g. by remembering in the ctx that a suspend was done?
>> Not measured.
> 
> Correct observation, however I don't think this can be fixed without
> changing the napi_{suspend,resume}_irqs routines in net/core/dev.c to
> return whether suspend/resume has actually happened. In a later patch
> to netdev, we want to introduce rcu wrappers for these functions
> anyway, so we could propose the change at that time?

Can be done whenever afterwards, yep.

-- 
Jens Axboe
