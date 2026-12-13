Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166232;
	b=fQMekFQEx/ShjhJ11v9sg/7uzO5K9kNV7QV5W40TFZgxWKLxFjagolp5ff9CxTSe1uGJ
	 JdPIXG++mwlqovls8SlL2vWKcNrqBxdlIp8AwVoba9lxQ6zm0cJIqbfa6pPcJmFyHJgFE
	 lvom381KQviq3jrF1YXvHgJxsuusD5KU8ftLpQjxfh/+OVRhHLYJv1AC5r3OmmmTa06TH
	 TDdByzbwCbms1vxQq80CTlzTFl3BWOwdcecW4ZF62Ora9RrQqAEwUfCa4NM2Fl9lxMdWU
	 eGoklsDg3un2vDMQ6Q6qNA2+EBEdTk+BJ50hnOitPzq/dmRIiqv0EfHCwZsL3clPHJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
	b=va59PPsvYmKervrfIBuWNjixmd1HQYiz5sfADTM+X8rniFoubCeYeHu0ICfHw3iC83AX
	 8EssvbmEYFWBUxjUrUc/zzaFXq3jfQEklcm+zHkgqFYRP+Fnu7q7ddF40pFamDSYyPbiG
	 7Jc8SP+YfmfkxpceB3ahadk8Y9C1THw3j+7XUKY6zMr90hki2e1Oclvxpv13MdZTcxNk6
	 3VbSN4jaF4end3QwF9nYkV8wXrrZaxB7X4ZQlzetgrz2QaztE5/Y1Z8m+4nqcLdSKZdNf
	 xKnILulcCx9U8/oESRzStXEiYndIQmClxZNxGKytpgtVZgMvV/QQ8m7C3/Rf+X6EJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rRaYlQ6L;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3B2606A329
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 12:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3B2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rRaYlQ6L
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso1953215eec.0
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 04:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797166225; x=1797771025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
        b=rRaYlQ6Lsg/UUyJKuaznvJYPorCJ24h0wkPKfei6L3vE6nN6ff+SA3vhb4doDkahAr
         sDjj3+GXfoP8t2A5pZAnsMRxrMfCs5ICkBm0z6n+4ikWAG8+hsEbFBqVf+ZqLWP0fYbM
         t8COSWHtiRYxvgmvZuHugxs+ErugFMKYdl7ZB8S8JNYEY0o45n0tL7ZY8w3i/EvaKAQz
         uBxxkH29TEWMtBjmMuHybtsd3xnwrTCdd2qQiNupt+ZTViDx9vY/jkMZnZEzSBLqWIB6
         yiUG5dRfVnVeHnd7YHTHVJlMX2mOlYRNoXCiT9Fr4PaQwrTnEThhtVW6YrPFSGz1B/Al
         CJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166225; x=1797771025;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
        b=uXl5fEzNQpundwLRhbYJJh6XVlui3xxixzXgjzKF1InrOieA7YZlogSuAjhF63ltwr
         YVP+mGusOQMItAQAWDQgUfWjNCyrqLYnALITB7CCpBElNlO8PsMWo+w/yWHQV48iQ1vh
         uto+l5K+MP9y5bDCR/shRmDUWfRrAjx6NzrS8ugJIKznVVbLm6D3hX5sykYIl9kq6LzB
         yF6jMKlKbACx4LNBXVd4Qt9/TszBWZc5IlE1u/wryRBN7TPIYwHVIfsxnfhJJM7dT0XL
         C9NkjK+/IDEc1ZrreKxomtjaCHTpgu4sl7uePF5oxUBgvFJfhWCygiIlCRj4KzAvsCHU
         K2fg==
X-Forwarded-Encrypted: i=1; AL+hErFh7c2uyIRFqKo0fDln6wWxL8C1LirK4lRfWJLR+HvuJkxMPjQEfgYDvAqHhV+Laz22cam1vLANzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc9vZbO6nFtvcSw3/TBg6ULgYuPctY1ffToX13b8D0nR0oNMN+
	V9OXrfTRfkQ2PPNAtz0IkinBAGV6qoToCn8SQwb5s9HFC2Ni2f4cCShNJ/4T2Li4JvKFHUTKjyq
	GQW+ZdaM=
X-Gm-Gg: AZFdTZeRcfaUQK77bCyeCpYf+akXMjVHNvwyk1a4tXF71wXti5nEHfnbDRFIhBQRTcE
	3zseBY5h2pczhEXdv2PxtzoBM4uhVdXHJ23bZsIBHxcFmhbEFMlGvPqzphDvc7RU/Ri7ZQXUHGn
	042u00X3gsmi4Wk8kTWEPPyh6kUHu83PjjDLlnL/GBzprU2UyIUjFpcJ1LgvBCvkPGEWFFLbvxD
	mMRAR5WzAKqqDPunniwM5z01WzF1Y/nItLjyC4h7gx8k75CyP4hKQH3qPrmuDXYPOkraFgMTTqI
	44UI1J+ih1grJt9+GqiWoHcB3O8RXOAqBlddh4iEGpKJYAgwF91wkHvphdA6RNYmrpmPNvLIEkD
	/pcs7qUO5HEyujKMBvBgKA5c5rbWy7NLMQdpJiK0rZYvy9kJdGwaEzXr1l8NR0ZeLwdtZtjG9y/
	hUfEEtY0/EB+kpQaKj5W4exJFluX1rDBlEN8H7aVj87GCsRYcep6DVXRND928OOrxFT6uZSBqw/
	8rx7i3ut+8BvLqcQ61xM+Zrpl/XWJ0Kftzsz97YBWGgQVyJxfCA9Y1/7au2OyrvGj6iNdgD4xQf
	Tg2T+IzPPsTs6Dl1wGEUITM1BcwzRankHXsF6dU0G+PqBodP28+RcmCEis3LCnT4CUpjbYn0gdC
	9TvfAtziL0Klx8l+bU4abvn0sy5s6l3Zs9OJ0BEEk6twuQiiQ
X-Received: by 2002:a05:7300:b507:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389f4c7d6f2mr5899575eec.11.1797166224902;
        Sun, 13 Dec 2026 04:50:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm19708155eec.3.2026.12.13.04.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:50:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Jingyi Sun <1045704958@qq.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
References: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
Subject: Re: [PATCH] io_uring: avoid 32-bit overflow of min_wait_usec in
 io_get_ext_arg()
Message-Id: <179716622377.225594.17008682763273897189.b4-ty@b4>
Date: Sun, 13 Dec 2026 05:50:23 -0700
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


On Sun, 13 Dec 2026 12:08:14 +0800, Jingyi Sun wrote:
> In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
> space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
> 32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
> 32-bit arithmetic before widening to ktime_t (s64).
> 
> For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
> wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
> ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
> and causes io_uring_enter() to return -ETIME after ~1 ms instead of
> waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).
> 
> [...]

Applied, thanks!

[1/1] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
      commit: 6b1e08b9a4be08fcdf014844193469a12eabbac9

Best regards,
-- 
Jens Axboe



