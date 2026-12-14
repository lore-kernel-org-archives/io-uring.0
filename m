Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275891;
	b=b2hCewhJNKb6djsNe9yhOYZ83UtGxdVVZhm19nUOQMmzXYcB80PyPvkr3Nz130hXKY+j
	 3/xOywB6osD7/MdS2+0JVk4lZhF+MHW9P7w2Ow38zshHwuiXp0aY9IgBzQ9cDKRPic7be
	 qCWNBKhUfAcUPHA3KupD2YJVm1UIZSJkf479UqZne5Y6gQKsJ8EcJabvjGy20tLj4br2K
	 4qUe5PSRplJbRZNor97ZnKVOZtKi16/mZzhxDrGuHt/y+A22F/LGArbEwuRMK0uceYtBa
	 eqgOLSQwyQf9IuKsmEwK5jP9yZFv+HYbTfoJ6wxBNUZVU+AhN0VkHkDChdW9kyzr0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
	b=Q0iNENPSxw6+Z1LM5khcDJjaEI4PKMivh/f9idmwDToIJQ5sSDtCosvzO6sVPQhIsG6V
	 JnZuG1Gq51RlnCW9vNo/fhDW8bci1lDfTyDSTARWXYh0oArRDGBhVosEhfaWnBsCkC5qF
	 JGEKofEnTAZkXpeG1pHj9BWVGfXhq1Ws6m9ph4v4jz+5MNVmGXiE83VwH14bsZBk46nxy
	 pneqISgtQqO3uH9ZUJf7QVwbtEBS3TmE3Hs0yCTDgAbv9j7mfC/VQHzHKRUTS+adPx5zj
	 sg4E8bl+vahb+X4BJQYOMGRHKwN2nRneVZsMCMDlfPEomqBgfeym141A06dMhgFK9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T3u0RGON;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62864606A32D
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62864606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T3u0RGON
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so903053a12.1
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 11:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275891; x=1797880691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
        b=T3u0RGONowIvrOKtJe1xZ7FTM3b+z/QPdBE41wC6hawdomYA8x0W+fDzjP9RRqJSVN
         PsOQhfcx9NJ8rEeihxrTr+k6v7L3JAfR+9CiM9eE1KMWpm2jfXoFb+sO/DTy71dcfw9t
         tZDk+LYRISypezkgBz2ZWzIUDXBT2Ge/3tNL5U+OpjQ3mMkvg3OCNrhFci0msQmOrwQb
         D5bZt7ECG9NBYBHmCKcIOofe1Bm9QbeiROzKQVlCRow7lfD+5NgTWMLJR9rzJQ+tX5Ny
         e1jQSW/HbfUtGf93LeKOKNx1li9dC6X2KoCvKEVmG12U8a+MJpSmI+MOhnqqHS/t143i
         Ef0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275891; x=1797880691;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
        b=tm1+p1SPo71uiYDm39M9EK8fjfeaRNHstyPjStZrIyKmPzUZGN3HSdfAIG0W1qZDLH
         eIMd4Luf8ljQMbW6jUABRpfIXMkAT7MiIVW/FebwS9i2iuKUNO6i8doYVHLXApRyWCxp
         fpY0VVrZjbhkyML2FhPBbfPiKlc4PMPJlu5ZktydUjJqtKaYddZx0d7BfPATnNogPhpD
         OzHM9todTD1y4k0HyHgh2sZcu6qSLhsr7TdacXPdAAkrC0OxYa7GApLztLj5lERZrl0D
         C8lQ2wGkTew5Ev7Z3t9o2dqLkyMAN0YN4LEaYiBoiIOWN4JmD3fmESjJr7mtIRRAel3d
         mC+g==
X-Gm-Message-State: APuU4Z9dXQDA0k6iqKGfpORtCB6BXcSiqSdE/G1LFJd6fCKFoVHRUdiY
	CrQrEwd8MsqLEmtTUuGKxpAx9fXA1Mzbxp6ggxJ9VG88HrVTPLPts6Vj9A2FJCd+5fY=
X-Gm-Gg: AZFdTZcSpY7ABIigjo9MasZN1++sHj1Z2AIZwmgw5syyWM8Zb9bGbPp/8/W/9v3giRy
	ZqkNlLZ/jwPzF9EJZm0TkxbLwPQ2adKFDkS1elkL77GITpEdGunMLJaHp0o51kgK1sy2zX4z1OT
	a0GPds13i4801cAxZQLZpWNzVPgMlRYhomObmcE+r9OQmxw9aPap26JDTAvGnS5fV30rnSMHva1
	POBk9uBuqKl5+DdheO7Eu1FGDCdtjV5iCXyQV686gkV1XrFhy3yUKzaVUyvZkNdsv2GZxJAONiD
	iyeN/WzdgjBRwfLzv9kXIAprr4PJANDsCueJCE3BFGUMOCLO0lTu56fPLHE7duyDzZDxVY518U5
	gYXHwyScPCQVH0FmwMTcUWjPDIPbgxicryc6RrGEl52PMSYLGMW8Nq2iDU1HDLbWkiconIoK6Jz
	YCt8YLrVoD6SfBYzU9cewKwhXfQko7yLb1oUpIWIwoeqKXGVnTS4AaGHJ0zWo5elB1kRAC0w0Rn
	kjrSJSBVEInsdPVPYR8baNFoCn+TKQZ8TA9HKVC5hOAR3r9Y8LBiHeqeU48kh/v13oZcSQqOLCk
	X8SeltvqlAxr0blZO/xeIsLAbirmSkGvXWnsremtj/aYF0fMGSKxkJxrv6z6A3OcvoXm/n6K7Cy
	ZwBp/TDr37PPOXQ1F2jY5gmzBXPEW50Q4RiEOG3hlJuvfCdlH
X-Received: by 2002:a05:6a20:a124:b0:41c:cb0:9fca with SMTP id adf61e73a8af0-4233e93a2c4mr6822231637.7.1797275890725;
        Mon, 14 Dec 2026 11:18:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm4588456a12.28.2026.12.14.11.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Colton Pawielski <colton.pawielski@gmail.com>
Cc: io-uring@vger.kernel.org, Helge Deller <deller@gmx.de>, 
 linux-sh@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
References: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
Subject: Re: [PATCH] io_uring/memmap: give ring mappings the kernel's cache
 colour
Message-Id: <179727588989.139669.4956008099322509446.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:09 -0700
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


On Sun, 13 Dec 2026 23:25:05 +0000, Colton Pawielski wrote:
> io_uring_get_unmapped_area() gives the architecture a NULL file and
> MAP_SHARED so that, on CPUs with aliasing data caches, the user
> mapping of the rings gets the same cache colour as the kernel's
> mapping of the same pages. The colour comes from pgoff, but pgoff is
> only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
> it is 0, so architectures that colour shared mappings by pgoff (sh,
> mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
> mapping at colour 0, whatever the colour of the kernel address. This
> affects every region mapped through this path: the SQ/CQ rings, the
> SQ entries, provided buffer rings and zcrx regions.
> 
> [...]

Applied, thanks!

[1/1] io_uring/memmap: give ring mappings the kernel's cache colour
      commit: d89a4cc5885dfeb0ebe6d27c3981080d88c95422

Best regards,
-- 
Jens Axboe



