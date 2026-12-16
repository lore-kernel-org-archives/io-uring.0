Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388468;
	b=aSPtKNw1onajBXedP7aj4/lLKM5ddBLGZ5RBEy/s2JGs/UPeSgVI8dD8cmqdsNnyi4nK
	 OJRwl+3r0MUgZnRHQHX8c3/ZMKKyFk5XLKpkyb61CUMg5UHJ8dtDowReFj491GOu4X65/
	 Tw6XdJP0sUAmmrDCG2XJi5TrJSqfhPMXpssLZE/04/y/rey2jo8MD6P4aIL7fEYHu9uFG
	 kHb3KZQm9LAij8T791PWjp0hbniqTDHvr+U1CMA4D9Uj1hXwq/iAYtSaTlgOM82FF4g4x
	 AKbjHHEvFAyymqICn1DcUEiPLR5NejJTkds59b96GMzsUOv/jFYIy3DERs0boweDyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dgbq7Ur94l1vCqRhZvbECz0HL/ToVl6iWaowfNnnRvM=;
	b=3D93Ddl1HyXUi+WgqO6MOy1jrc9v2t/04mBPPTYQW+/ufSW15NycwvMK0Y5Fz/ecUu5C
	 nQub9SvE4veto1LoMD1HVPgllGhzx4v2AXRG/hxZ13EWxkdNCfJxZ6qa8FmzxD6zV8VNt
	 K3fXQuTUPJzxzh8YutsqrIRZw95Gq7e8V5TKWGO+rKfg2FzHrs6NeJfG7Bwch9a6Rn34R
	 ZRNhaw83i7v6TXLGP0YpOVssoIJ+oaO09nwhCOUTgRBkHll6lP2SCxHprvsFt2PLjVXzR
	 f6V6rBkbP3pKD6xYLicNtLEDQTw8yee10akZN5DGA5PnkQ1vmLzrRSgyaMPwdDqprmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/ydC9CL";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185A6606A327
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 02:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/ydC9CL
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1142884c88.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388467; x=1797993267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgbq7Ur94l1vCqRhZvbECz0HL/ToVl6iWaowfNnnRvM=;
        b=k/ydC9CL5AS/OexJBZAw4IA1BISdFvY5x0fjRmUgkWphtaFCeGKjukvjNsTMqGlSH6
         j0m2GeQADwt598GJVy4O5yi9q3Y1xWQWMH6nMoAKYy/KJKKxpn/HFRV1H56n8fBcyaKN
         Ta4ipbtIUM2tnTVzXkckh75r2E3pK9NVb9gYHJMI3zz0qi1wyZYaneFlStkE5ryzXhiP
         /ZR0hcgVdBCoAUiHmLqLRR+cZ3O0pvIWHsVasHZPNXEFlwP0ddVEirK14sqOLehoPNYr
         bJibqK8bnrlS3HVWUOwRj0YKsg16bz7RCEehRVbR64olHdDCSrZ5eMDC0jLfB2T0VZSt
         XiUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388467; x=1797993267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dgbq7Ur94l1vCqRhZvbECz0HL/ToVl6iWaowfNnnRvM=;
        b=Z9v5YyYESny68bH9JdmRHRBlXz9csj0bWmG3K53oS6MKsbII6CszvzU/q2ZzqP/e6S
         ptvjfUtUU9Qt2NxXrJ4dAtjVtZV9g10JuhtistuLXXlbfrwdZHh6czyKw9TVuu5pifEA
         hnyPqf+5OmOJLG+EaoLC6rhfJT6mI3UcCUM7Acln29MaZfGxvFZOmd5PwLAVAc4UF2gc
         9C1oVomTRGiaDyQrik3CeBtmKCZYYsB8NpXeh3eDYsq7lKl4+34361o7RRJnTJcKmFwz
         pRFO/MyzMthBILWAvGm9LsZGMp+J6tuEt/9m5VaSWLT82h1ySbPkVHbJN6UU91lAGKnX
         A+kQ==
X-Forwarded-Encrypted: i=1; AL+hErE5eni1ql+6OpMzxzGm/4Xg2BE2S5n7KulnU8bOkdTUCxqMm+ZKtB+rbpjS+RAin/K6/22EEJph2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+SZ3nm6Dzn8i7+Nz3GHLHCM1J7mTCrqFPERvPWTDv05ZL3HHL
	fDRZj1pjJvGdm6OhKipbN93Ic0aK/sn9DObsSdi+HGAGb4AGgmMdbw7t
X-Gm-Gg: AZFdTZf+3UwzypfgrHgXpcZpCjSYu0fZSfBPVgJKxA1z6bPfenudf2uROgtyq8OIsx+
	/lJbGWI6HSP+rt9Qrv5UlJcoXT72Nwd1k4oREASIaR0z0WGYijaHQPsmUKGqvO/gxBdi1oTwns2
	Aj7j56Romq4EhMP9TXiHdvF4JsMCK0owA4Ufg0P6IpSgZBGF+znIaa6Yxy6JRY73p/QbDZfW3Qc
	Dg8ebD7KmH+Gdgu+JjqhkXMHwGxttynLBn94V6Rq2qDaUB5Rmk6oPMIVWNqLpF22yS/OapVNvE8
	TQ6W4oFgLitHw2put0KhVFad8sQqUqH6wdmNLNIGkcRJWRDy7/LuXIyjHNmHyf+PS/S5iIqz2JS
	gFMinxLvVz+UlK/PZI6d5DF99rY5b6aNMH7mwZbHKebpYmP7WNr11px5jweTWCca/9v4ZSr6I1b
	NVDAV67m+UJQpvmOC8VD3AbzK1aCkIRH99RA93RNVlyJQ2pg6tkYuXpvgMHeqRziT7z/pAdK1Z/
	gvY8uCCa/76OH1QPKVMSbeOZpOEa9WAcdUnMraJcNpGhoSct+KVxzhkd0O87ndNv1exvmW3lVlh
	LIKCmu24RoyLQ10lC+NO/YRcLTnGi+9zczARZfQlwT09agpsouWB/cO6f6fVskaUKqWwU3XrUic
	C3DGxZtgH72H3fUHk4sor5odnGN546SqqBzeuKfSdS3QOYsp0kPYNDO1pnQTFOLozIGvF/bfEe0
	kmcsnTaJzITYhcmQb0jpun6pgHDkwxlYX+G7ApnhAe/24OF7nCdYZNgRLeXTHLf7CHwM0/hkb9w
	z0FTl4gS2LPvqAO6hHIPbl+V9CsyxF0PJ76o31xg+7QFuzg4N9NfjegNLtvHDvrmdlCduk+Raty
	WA+DXPch3ZhKBiA/AmIq28dNIroZ7/zaWZUXTBPjpekaFyevtHxGCWeXmLVrgJDtENVaU1lc
X-Received: by 2002:a05:701a:cc06:10b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1b8ed826e1dmr734246c88.7.1797388464636;
        Tue, 15 Dec 2026 18:34:24 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm7875761c88.5.2026.12.15.18.34.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:24 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	linux-api@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH v2 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 18:34:22 -0800
Message-ID: <20261216023422.50193-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <0b3884f0-075d-4733-880c-6048cda88c84@kernel.dk>
References: <20261216000112.77497-4-miolini@gmail.com> <0b3884f0-075d-4733-880c-6048cda88c84@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Has issues: v2 fixes relative waits, but min_wait on an absolute TAI
> wait and relative TAI OP_TIMEOUTs still move with clock steps.
>
> Since this is a new feature, v3 should be rebased on for-7.5/io_uring.
> The conflict itself is trivial.
>
> Side note: Artem's "[RFC PATCH v2] io_uring/loop: add timeout support
> for BPF event loops" calls io_get_time(ctx), and 1/2 here changes that
> to io_get_time(clockid). Whichever series goes in second has to be
> updated, or the build breaks.

Rebased v3 onto for-7.5/io_uring (updating io_uring/loop.c in 1/2 as
well), and updated 2/2 so both min_wait on absolute CLOCK_TAI waits and
relative IORING_OP_TIMEOUT / IORING_OP_LINK_TIMEOUT with
IORING_TIMEOUT_TAI fall back to CLOCK_MONOTONIC.

Sent v3.

Thanks,
Artem
