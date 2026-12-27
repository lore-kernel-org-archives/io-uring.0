Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335297;
	b=WSyKr05NIEn8nJtSmrArjCum1+CtuCP8MBaguxVW2u45T8oOBIuEPKUeX9LfhEDuUKkr
	 koD9Awrb/H8T4i4QW0gbT7OsVUNU4TMmdrL3rHk67qZqEKBg4mnUjVlWTUCSuIL+QTMqg
	 3MeTgI/flpihRNhi3GANdTnBy8WTcLFXe2KEXkGMwAdyUO/NoSJJwfOGAcgqpyvZCT7sk
	 vbt2ihWihEYXOD5e8tKtHDHR4SlHA6BuBeS/suxJlEDQk2kLrxoLf5Gr+gvE/EefIy4TZ
	 zU2nsRabmPAHg8fUccnhZhM7fhfxAYxoDvFzA7aGC87QvwH8w0bHFyUHHGLhUf97kRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sAIcCsS1R39JYIkrkgAtJWwPxgYHESo+oOYYzTDjRTE=;
	b=1fn/asqs/FIccPxVXfO6vQ4ZyfHgk+UXZXVO6vEF9TFpOE1kxPRZmSNwjRwfJbU0UskK
	 LTlrpTtIjEjKhPmUZBXnxch4RSAEAVhTFPsdGV+2I0j5pZFzSzcuFnOuoPXxtNKCKQRHe
	 e6B0jWvnEcFUe6KU+eB+/PAhyIWnEJltsehjMmwz6wYDT/lSL0o2wqm0ylAag9rOMlp53
	 0gspmOtyg5ZOE2WQM5JInLBeMfjLU+gRvSA6ZCxEJyWrslkTgxBteJKUaJk3cfXpqK6iy
	 W+PqqGAiqS8buIfZXhOMDSo1ZZGa4PzC2IrN3B9rMcVPovRPN7WSvcH9A4U1qW20GhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="yflpQj/V";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A47606A31F
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 01:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yflpQj/V
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7233255eec.1
        for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 17:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798335296; x=1798940096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sAIcCsS1R39JYIkrkgAtJWwPxgYHESo+oOYYzTDjRTE=;
        b=yflpQj/V7+YA/dzsP7bQ26U+MpUmwU2LachArmvyCfHhJtNUApIzq3WCsdkp0KejVh
         OHJ3SNH/s4opW4EWL4zG5QJhef6IDAeceb6mgmMTuJKVs/9uqXIHK+C2vtdeeJoPafeV
         GmsnwfI+IWnwFxajGPe12sFONmVxvsGgiQc5/BBEAJ8NyTpjrKLCJHhTkQ07LoqEx86C
         oj1LLdHmF08Afu65h4pzrlNZs2inDKzCpwOKtS3KqIyt2ovcbHi22oI4VO48x4JwEwKA
         c5NtxLr9FJmGP9TW2sp2h2ABCPPyzElyfSu7DV2oE3egZYdc67f03ewNJBZXntNy61eo
         dbyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335296; x=1798940096;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAIcCsS1R39JYIkrkgAtJWwPxgYHESo+oOYYzTDjRTE=;
        b=kxPhXRE2c1oLmZD/+d239hxpD8QklGIXzqJkK09OFBBwnEnyFDlLCBgZzYGAfto4bD
         QCesesl9RwAWEaEtybmbJ2086gszqSVkK+OzsawHftNxfovecL9UwdGF2tgGE0MK+4fM
         7m84s/N1vPvXsLs6JwTnwEWuC93+OdQboy34zHEnFs2zMnHx4lpWQxw+cdWD8CeoiUHc
         4D/gQypPKvEedHAb3yg94FFOy0LVqXUZ8ZDkLkT7KdyoctNIFvqPwjsTJSS9us42jSqt
         y1400HYguZRLHpaDweaqndcx+sXo6TgEmn7BtuttoTYsvPeJD8QIkRM8+4Eg7vyaK3Uk
         YXXg==
X-Forwarded-Encrypted: i=1; AL+hErH0at2kiGj5uFARhKf1HcNwpiBy5Lilnc05ZPbxorWbCYwhQTBE7dd719yz2B3Sh+5WiV26rFLFyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDTGhKAty5hywaYSjGxgSdaMV/WX6+5JeABxxY2iBmuDVewoMR
	piHhViv08+9il6q8Mr+e9GtUMBOTBApMJVpumRdRirPN27XsS1SIXG4LiIP3qYAc2zJUqm8x/kU
	hMfCMZao=
X-Gm-Gg: AZFdTZcxWp4FQ2NhisW7BrHsz+kblM2VElDE8vG6f2HSkIGddiCrZ3KRZoxR54ro08W
	EiZe31D0V275slCh7HO/2xt92yXPRAtVFKtWyfJIhEq4om+T0/fY4UBtMb+15V9RbWxWSqPvk/G
	WsjKxhxZloURXyK7jd2pi4mhgeqzU3EzLZeCT40BrTeDIAspbiD0w+rPXqQAm25yy6D7LBlUadY
	E8arpqg6xxlVeLY/g/Uca9CUTmT0ozBoUtgZ7GfCUD/0WHnVxUgaxDlhI+7MVE9/NUsDhltAESt
	2THq2k1LW0i/3Jb60vKVwLhUwEguyUSYczjmdpjs1eVwVGjWbXVeJlDD9XS4mk/64NxsajWXqJz
	U5wZyjnHFzaA4tKHlfHvp2GP7dUvmIJ/DPuyvW2Xjqh1W1FVKRCl9h5a9YGbz/uSP69va2I8Wgk
	A/J7h8GdbSN2ZGxDP2Xi+xDGN9kl4tAS7z3MrlhpfUi6cG8G0XByLmLi9JzdH5sWFi2mgPhutVC
	IC79TTM7A+z6V18d9T1qJLonnIrhMtWLS3tznIaZAXrkN8lgFe1ZoPLeicGd90tO9mpZ2LdAjUo
	bxvILrqrz858L8eB+tirLLUMc1uxfT3r1q3ibCKJOM113kkwOntfP8eTmiayBE8A2G+PVsSQseJ
	3azkCADx2nx9Gn/V0htyF2O98S/JEPyHkP+ZgevJzjNeLqZ6hGFoIISqIxpYVMD/+572XrJYHdA
	==
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr21504956eec.2.1798335296358;
        Sat, 26 Dec 2026 17:34:56 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm72897211eec.4.2026.12.26.17.34.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 17:34:55 -0800 (PST)
Message-ID: <7ef41f10-2720-4b6a-96f7-584f6a566928@kernel.dk>
Date: Sat, 26 Dec 2026 18:34:55 -0700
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
Subject: Re: [PATCH 6.1.y 0/3] io_uring fixes for 6.1-stable
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
 io-uring@vger.kernel.org, gregkh@linuxfoundation.org
References: <20261226031650.3147419-1-axboe@kernel.dk>
 <2026-12-26-1-daily-reply-0010@kernel.org>
Content-Language: en-US
In-Reply-To: <2026-12-26-1-daily-reply-0010@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Sat, Dec 26, 2026 at 5:48?PM Sasha Levin <sashal@kernel.org> wrote:
>
> On Sat, Dec 26, 2026 at 03:16:47AM +0000, Jens Axboe wrote:
> > Here are 3 io_uring patches for 6.1-stable.
>
> Queued the series for 6.1, thanks.

Thanks Sasha (for this one and the other 5 series)!

-- 
Jens Axboe

