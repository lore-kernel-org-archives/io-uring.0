Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568388;
	b=hgAdSM/cl/9mmlWQtmUzvXt4cvDNmKlQYMIF6izAk3JUs+WFxHogcimIASvgDzHKpS3J
	 rihU7jxXBykHvLqbnol1uo+BbyfmI/pMMo4nlC2qIzASS9IfUaeiuN6BW4c7FU53wrR1B
	 M7S1tcblSarbK3v5aXsufN5ESgfmrKxh2oR0SRUjc3qEs9KuTXcw99AwkDq0y63StB1oh
	 QCKkb4TlQbbmUe0Ri3Wd1H0Iwup/retCiydIXiHyltdIZeM8wy2RbmmuWRUZKKMFyapyH
	 F+VARnmuagE5lqOG5km8vs0F/wUP/P2ojdBp5IBxoI7YX9MYFagCgEl3f0OV4PWh0WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
	b=kCEg4ptywffPGZDenmq7zgi81Xn3KLuzq251M6T06A3CEteoUBxXxgg3XatiTx6e3U0r
	 8EY080PoyU7jz0+LD/hnisrNu+24zl3TWq6r8Fo6Nau7cCqwwb+nyYaJiCpJyrwosQrRj
	 UxwrGiHXENuxf80T6XJ10gIuO+0sok4H1IgZgjQjOmSaqRAIE0m/z+yz1rjl9FdA+9KKg
	 ZdBBVN1P1Fs++uti6e/JOP4+vKbjW8PffjILxrXIOEjQWgtmrUAtTr0CPU9fKE3YG1DS0
	 MwIb9V5jetemKUxpzvqfMpPYcZJm/p8aAYpEJGUWRqtDncSQHpQrOandgWYfz57viLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Qh6xXwyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99388606A334
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 04:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99388606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Qh6xXwyx
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6806c12999fso1459435d50.1
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 20:33:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568387; cv=none;
        d=google.com; s=arc-20260327;
        b=IDuTgYh+pJ0MtXFn4pGUen+Q9slnt9PGGs/uVKiqu+mD9u4rXWx0IeGOMgyA4tYmLC
         i0u4uqbapYGx7/b+m5V8Ks5H51zUoVdjpvS3UsE7VHPAexxHlf89yfO1RYyM1fawGQJ/
         Ny1LdGVoiwOzVCBFX+Mqqkv2A8Fkr3mcraGJt+WdKF0fY8RdiSuXKvp0VHcGpLhhcpUQ
         kahfEP+b2QfFMI85qN1NGJIVhHMKHXEZfLXG7IIkx9kF4vf2pjS/LYQiZhsPmGucrPLx
         2DgSBYh8arE4VTPoR64tqxMViCbCjc+glmc0zzauCAIcphOKyajAedpDBAjEsh2WssoB
         ic3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
        fh=TohjiXqKuhAj11mVS3PCdYfCoXve2Ie8QDEHq4yu3/Q=;
        b=nk1ARmXIiXN9JSDqniU5syvdeRBwd9AdLrP8NLANW+8M6QqosT2afpTafQCtJ/lCmO
         YrIBIA3WJWM9J61hqhwSpXjkSyg/K5kGZ3qQlyHDjekw34y5lnrYbgq/l0yWRg5F1w2v
         7dW0DsVNV/HgMtF6pGrBTK53AE96xIiFfjXfbwmkuWJMv8qV0/0XcZdphxlUb1SkMxhz
         TkVyLA0s6iROPFC30KYXFcKTxQEmxz2GBJSKiPdEa+rRJcqrCnA0f4/26yiWycMGsI9S
         yxI+BjGDL7SNfShntKyEEnqGvZUdX4XB5yAWyEemtdt6s8O4GwD8vbGEtiO6HnZ2+gWu
         Cqhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1797568387; x=1798173187; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
        b=Qh6xXwyxGkVzwHx4IPJuuV5FN+JO8F7Fo7frc/H7BncXl6VDOF8zywJGyMtQPzWyMD
         mJHvaNP/Ds/L7/owFEoMulXqgV8rDQObsm1YOUBNfcSiM1XVGNHqWG9yKxmWRfVHU4zm
         ckCsmyts/FjxLoQWcpQUIWfDBpCIXWNcbhtUBbI4f1zkz0TKMAql+fjd4ji9rm5n0+Cg
         klrF/Y0M4u7DyrS1tODp0HO0srt+n+YUVul/ECy8Ln8N3TQAe2oMZYdQsbZCvlJfGwXY
         edrAuihuS5u3HQlLjeNKgWTQ4+3zLMOXo6J1vjW3Z8KMVaL+Pr3pLlNkNjQokZ5/GZHa
         21BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568387; x=1798173187;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
        b=nIeDjKy2ODkIiGd3InlY9cD5lBRld9eBMy+eC938nuyzDY8gHaSnrlZBMXVphX+67M
         tiX6q5zKQdkmZVL0hXFdwbVkwsy1HzYKO1AY4C3lTk96WM9JMcA88z2zjTNcyqPuIne2
         C7M5Dx0w3pY2C8K68KnT3QdFGx4CVOrSpCVo8ZG+03iBuvIbhXxPutQIPtQGffsJIhIU
         hEEmqszEIqpW1wl+H0wwLHLUyf1C4FMR1tWen2OY3vywvdwgmr8rrMWMNSxdbZUJDXig
         OSYn7+Y/dPSrUuI9Aqf1UpQqITlp8udzzsgfembUE3b+DWN16e91lG9Ic+COneSwitJw
         EWhA==
X-Gm-Message-State: AB4q+uHn9psfBI8rMOEPhZrGuaR2/JRADxgtY/dhwh0q5jGs25+3eG7j
	0FEvCuI2+74ezV8fJWsDHAnNmz8O4oImRgA0A7Zo0Djr9AyN9EiHu/vRZvl+fw4Ru5zuK8rKaMz
	BHfIxO/ZWsyopvSDoirr1Afimz3JhahfLojR+R/lYzmW5Yp4JYUwHyjJIwA==
X-Gm-Gg: AZFdTZcP83RlTjGf3NOuQ2YTUEXZdcmOSyDeZ01R7qRZ2AVP4UzaWpkBamPeVAwjBG9
	ME6KVJzoDDSO6yLCXzqtWyZ7KhQvCiy1IIspnR4/lhBjuKY2LuE32YuHLoPr9KLvsdRAKBJKLHy
	eYWA8UkQDonV6pcrP/vjvlLIXN/H/bIJ89kIBZSauMsTCKOTXnIvRfkYQundkChgirkavmGx0XP
	KvoqRXS8F5d1nzZYOptYrYuJy8Arn7IBfzyX5Fuxq0/eL5E6Vc4OiKXplOGHRgLl0Xxz5rjPfqS
	f312kzQeG0lLt/bNWQugsAK8qcNjUaOActjzEfM9pq/CjxOI1k7Jx+nsJzDKo08NL0vsZ2/8LoE
	QtlbTgi4T6apT52T84Fiq59tigdeKxjCKoa3iJhMxOHhRj99iAwC4UidlfJGXgmtAeO4Qp41NuO
	YnAjhMBY+p3HUi0TjVKS5MuhHFMxd1l0y80a5W
X-Received: by 2002:a05:690e:4196:b0:680:6287:e13 with SMTP id
 956f58d0204a3-680bd4b0dadmr1440157d50.38.1797568386549; Thu, 17 Dec 2026
 20:33:06 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com> <a90a3ad8-8e50-4af4-8a17-da4cfde9eba5@kernel.dk>
In-Reply-To: <a90a3ad8-8e50-4af4-8a17-da4cfde9eba5@kernel.dk>
From: Fnu Samridh <samridh@modal.com>
Date: Thu, 17 Dec 2026 23:32:55 -0500
X-Gm-Features: Aa3M54qkQgagcRQU781ATLTLWbo3v8g41g_ClfoIWAwIp7803vBH1OOXMhteIi8
Message-ID: <CAKyepcQ_Nj5p_tOgYQuL3i3T-ReGgzQDiN0uMKeV8Kt0gadb1A@mail.gmail.com>
Subject: Re: [PATCH] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com, krisman@suse.de, 
	metze@samba.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the review!

> Is AF_ALG with MSG_WAITALL something you care to keep working here,
> or is going back to the pre-5.18 short receive fine for it?

Yes, AF_ALG should keep working. I missed it. v2 keeps the retry for
AF_ALG sockets. I also went through the other SOCK_SEQPACKET families.
AF_ALG is the only one where recv(2) waits for more data.

> - The Signed-off-by is a single name, "Samridh <samridh@modal.com>".
>   It's a company address rather than a handle, but it may be worth
>   asking for the full name.

Samridh is my full name. I don't have a last name.

> - The liburing test mentioned below the --- should be sent along with
>   this.

Will do. I'll send the test with v2.

Thanks,
Samridh
