Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275895;
	b=awbCKi3rAGJdvM4AgBik3ZeSRPj8mRHw1s2tO4vu8q/UBE62JUZy+w5dgbJ69f0RYzj6
	 9SG6KbO59ADoRaSzEJKiT6E5hUcbdQ3N5FrWTD48NouUKel9+iMk2rS5/aDNG+pYcUhRe
	 Qa1YV81NKwleLpRWAYZZv7fBzBPrHAQAsuCLULy/S2jasTC8rc9+6Qod0wiwHEYaBnoEw
	 xP/Vc6Y76S++1kmkpJoYXULz+ox1lySYU1h52LR2H0QgQg1o4yBToM+dsEQTpd4No+T3K
	 DZg8DLwLOJsi5mMUWUMlGLFtpnfheECIoX6m0fPkhI6pIbsr3AlXl8xRARj/LLi8qkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=+bpYPc/cV6oznrnHuNpGQxhkAVkXHdd96GHdfBRKlwM=;
	b=Uj9kBq9r7zot76/GDh0XQb5yJ3L1At5rHjlpGTysAKq86qzFeCHjwdK3Lw/Z3qVUIuNP
	 0gdeG8u43Uy51iLLXIoerOJESD8hc0SeeZ7PMP46qO2c4QuCX2scMG4D/qwMdngsP5gbk
	 jugf08qb017t7t+Uc6yg+EVVLZwS9eRwa5aQjyVnQZ8Mc1NHEIf/fdOaSaDTxJN2sIp8Y
	 3ulbqWPwXq1IQMqZZzNI1idRb93raYdHtZ17tQm2OgixyDSaB9CNAf4uVUxSxhdrD2z+7
	 wBHDDx1+tNvfTB+h4R1aw9DexxYnuJDuWNr5Z6prCnZ2HaTjuKwVxk15OOlX+y4N/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rUVMi2nL;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EB3606A322
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rUVMi2nL
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2675338b3a.2
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 11:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275895; x=1797880695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bpYPc/cV6oznrnHuNpGQxhkAVkXHdd96GHdfBRKlwM=;
        b=rUVMi2nL9gEbA6hutfGyBt+p5FkOJItfV04JKelKARBa5uNKDd9st/i1XKf337liV5
         eeRO1/AXYuVl3VlsnLV2llHNDEhse0jBgH6bo9ilAmmj/qkFP9NI4DcEq2rv1U39ej2Q
         2wXndAFa9XbsZ4wae9TS35KoDSstIfPj7ncjxSxbxviIlymbfijuQPGsjZSNn0/LA9tb
         9w+uEvEYYB5PLNeCjW1D5AwBKnpYEu+R9oDr+SlyNEz2gmtNpuxvA9YyjgCt41WUWywr
         C8J+TUVrZXgPaOI5b1RQaIeAhymwflBvJuJrNqmY0Qvho8byY8GnZer9+6P/faZC1bCV
         bFmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275895; x=1797880695;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bpYPc/cV6oznrnHuNpGQxhkAVkXHdd96GHdfBRKlwM=;
        b=j9rq7RL3j4BEKPMxQcB4v00tIbDWoeti30M7NetdMqf1ptcuTROSbw05Kt4EV9/093
         bAMt3XnM+IKuT09+olyKOevrQGc/U2x1SUQp6A4isP0Eoyhy5DZReGJBG51crd80J+IG
         EYn8Dg2cSVGV9ntaK4uB72blc8zqMJz/hpMbS+LBy61OXKCSV3L9SSaRjTe5FXR8nryT
         svzx8VJqR+cmiH+8AjqwSpOfARe8MrSW56GWizOJEmr7qhBM8Br6miDSU3GVBCpuPJTd
         a5vVYebhq+I1JS+R62By4QyJRDkgWyTsXJ5J7MjQinuXfNoH2wy/wt3l5h0lZT+CMIU3
         +kWQ==
X-Gm-Message-State: AB4q+uEAmwJfzcM/Rkt/ey+i12n/SmeNH/17KcH1V+u5NkFaCQV2ToF2
	BPZJJBgSWr3LD802Hmh9KF5XLW8uWl4yHSgIAEMNqvxVzNm4S5xt88rXq1QTmGsFgXyVKam2JBi
	okxhZJhw=
X-Gm-Gg: AZFdTZfNcpzzEyqjd+hTK2GM+V6xMTzA/8h0K2AMXN4Vrw62stfHeXoUU7D2STPPSvV
	CeB4cerT9leg8nGBNE42AB+QhNhkyUsAEgWjU8wvw0WNfcEwnWPkK2jKEhyFEblGHfZIrrILsUl
	5ISMI9D0gxEiYFQRxe/q1lXPvfCEE3ASSAkW2Bc0T14kxn1DDUyrH+70YfbrJchhQ7HB4iHO+bp
	HDHjSn8OB+vLm9gtGR1eZdG40Jf8zkAcBw4ssnGpqn4E2Re8PU4sAPkv/DlXfA19EYQnTgU/N/D
	Z3PDJTNgM53i5v7GENaDoYS+PGIvCXuKsWvvCSuJ9V41b9B6W8C06ZtpOAQwScGp0eOGKd0jNwR
	5igQ20OoHTcPbFSOtmHhVbYafS69RXZMB56Vvan7+ME0xDn4Ot1YJ9hjCYJIElMXjfMnJHsVXCT
	l0CApvf1DyfV2tGmmbtq6UTxagG0xxT7E/nso2HlrIZgQgnPa7ZYCTtTa5mtHLNAvzaiKds+MXK
	YqvJRNcjyyHyfFu7RfOdfVwexn0N2TSbgupXlpmmTeWbfYLlWOMJpYjrfFrA+RZghO8gth7J/ey
	mJtFN0NW5GaQEYeVcb3L+gpFwP+hg0b7WGEo1jex+BoZBdADp6L9qW2PWGgj6EXfqiWKgfd/ifa
	95WKxAp8rwIPdq9hBeESpPYfSGntu2/LOP2bCW2Z95Cqg7ywf
X-Received: by 2002:a17:90b:1fc5:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b8e9d30100mr6120997a91.9.1797275894712;
        Mon, 14 Dec 2026 11:18:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm12345868a91.0.2026.12.14.11.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: shaos <shawnq1@163.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261214055756.835175-1-shawnq1@163.com>
References: <20261214055756.835175-1-shawnq1@163.com>
Subject: Re: [PATCH v2] io_uring: restore fixed files when pipe setup fails
Message-Id: <179727589399.139821.10693830872639285140.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:13 -0700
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


On Mon, 14 Dec 2026 05:57:56 +0000, shaos wrote:
> When IORING_OP_PIPE replaces fixed-file slots and the caller supplies an
> invalid output pointer, the request returns -EFAULT after installing the
> pipe endpoints. The rollback removes those endpoints but does not restore
> the previous resource nodes, so subsequent operations on the old slots
> fail with -EBADF. Failure to install the second endpoint has the same
> partial-replacement problem.
> 
> [...]

Applied, thanks!

[1/1] io_uring: restore fixed files when pipe setup fails
      commit: da07a5ead34ccfbe3f0f2364f44c1067d328124e

Best regards,
-- 
Jens Axboe



