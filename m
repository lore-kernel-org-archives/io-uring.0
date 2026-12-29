Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583318;
	b=XDAuPsIykZhKGBWyCjCDmk8Ja++uIbBs+5wjh3bt2W1ur7qs+2xGmOZ+Is7ttqqiARx0
	 uFV2AVgMSfn6Rkt47nJI4o/rDkQ++VSCiVQgKnszk3PBfUcRbTR5lQ5aedScHOIg6qiIa
	 g8h2Fbm7n4vNm47jQZ3VPxG/AGe82ykID8O5b7JNFFbRR0SRApyuQLc63zchAp4og0gp5
	 nmjwHI7d8m/5XDRX+q2Zlp9wxB2B+TDl2xTxj7dDjw4e4gtHBq4atCq9EMmlQ/j+0wrzv
	 E6O3EM3eLcPfOg42rDSZXbdRyEzASS3J5XgO7jhIteX2/TFZARvJug4RRRjMnwtALTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/hESRcpuEcmmYGDZWiwyA247bZXFGCIn/K03lRPhs5g=;
	b=0gM41NjA0gs7vkM3+4q+qWsvC7MFXzirQ9wopIBpWgmlnsAvkqrMx+Sdge2y3HsOop7C
	 tkc7AmZijJ2i8t96CQPdJgV3l5+rE9msvKesUBAVTHcvzQ+OnG+9tT8OKgaDoYpKz+zop
	 NrnRzo/JCM/BFmkx+WLG/l/miZts7dnXA6QdrHDOpRqhNQtao7V4n1kI8vzvJRK44zZoi
	 IMJ9bI+XkV5zDuxUGQkySaqCAY5SYIQZCZBYRNWBw0/7FFsYFA9FEQQGZdZdexcTH2dCk
	 Hdw4hO2emk7lTWjpfHLDaMDrtZ0u5xijotAYxE/Ylr3GM+hCIBU+QJefQ6Ltg1gdG+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MtQFJiPD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B47606A335
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 22:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B47606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MtQFJiPD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so12723172eec.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 14:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798583317; x=1799188117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hESRcpuEcmmYGDZWiwyA247bZXFGCIn/K03lRPhs5g=;
        b=MtQFJiPDzinATowh28ofQWEzCshHKXa2lqUsqluk7Tt1FgptsO9wB8/qiAvmhpenhS
         iS1HPOST3SGjwbvRXTwRdo/Rp+lkLba11U/yVWXUOONwBbkha8Hbx7wZEDOPPXNarmZt
         Rn/NUwDTWaEqoRBl5sRYh2ZxN340B73W1Q+nZ87RGjzGgxkjtA499fAnVa7GG4UcihPN
         /zVLjPKJ5g4gBR5kwiFjs0on0ywEdhlsvfqq5+rnogHjznSOQxTREVDkDn0X13K9IwcL
         gV2vzEd6Kxi75+/Q6b1Bv1pV7xx7J8vE6FHn/QO4d7Tni7rABGbEoaqjiBtx9WNfgGss
         IABQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583317; x=1799188117;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hESRcpuEcmmYGDZWiwyA247bZXFGCIn/K03lRPhs5g=;
        b=gGiIXIfL1BWSwMl702FVs8cmrIJzxfo5XdTh0qsDij3C7N/hgEkKIuasrHUSDMqCrR
         f+7fXy1cT5GIHyfHhMRMvHI2JRW76Z5QiF8GSESjb6IMY4LDKleWE8Ka3BJ1yClp6dqE
         s0HjE1NuzDsKgbuJM57onzBlrbwahYXwd7Bhd5McQcFsWsg0j1tilGjznMFwJ+BIxMeH
         QblejQsrMUVC2cXCDNel/gyZU+28GRhvt2sUIkIFTClcwFTabQqJ8gDMJQNpSs7yLcT3
         d8Ng5JcHEhGTQNizLuLRdjHU5nCdUof04NbSRApELy8Sf/lIBIbuEryoAEskFLW1DVa0
         hy8Q==
X-Gm-Message-State: AB4q+uFnu4XCSMr4wIzjWc4H6UAEp9BDu0do2dvSnsLbaxS8Ee9PIML2
	+CSkxjD1MC3lYK/KIAzcBV1980hSXB3gqpXOJ1u64IPrreaSoXxV+p5R4fPiSxN5/xY=
X-Gm-Gg: AZFdTZc3Bmb5/KrKjdSUWtzqzH7nMDJSgRbS+Esm7M14sMR+p6CLMP0efFWyNmzHpGZ
	rI3Rsc2Qy1jdFXzH5dEi4ajICqMTuJ5KXPfYtleS0CkHHDwemaFbHfx/W0jtO0Yo8c8URGw62rc
	iyPmzy6G7p1ZrSoUBjsnXKnJav3wS6YeERc11DlIkvA44dfpEADZMH4zkOfwuAyuTVVzxLXYeh7
	JXB37B8sCZdBdFI7r0lHJkXpiDxoHlzXFWbrEod3jeEXxqyV1UNPuhi5xXRgHuwgZoQGDut3Hbw
	eoxv7WrQD009wguS5KhmvrVisbBx6iGdRvJ6OJz1mp1C7nyD0ZR9tTI7RI7Zi4yffpXrpNBZOOx
	5cTZH+0VhyYdPSiUNWDViZpB4CGLEonMBFwJharRFSwRNBgxKw3u0BTyHHOBDydI70f6PFu3cKB
	2R27sT3PlN6p1jmHLxi4uflulKsFoCbNPVdsbv2Uf0JuRbl9RUzvjz+vBMcWy/j7/CAy32Ycl2k
	IdPJOOVAWM0UL3Jx6oQkIxjefYF51fx6+WoXS81IX2aTlzIc5YLrDkJnDwQvqMKXRu/7ism8Q4Y
	jWOPz5eFP5kn1RFxczEYkKHcSTYde9GErC+na0etl0ou1BimevKxfS3mnZPASmeHhqddKPjAmfu
	F/4u/X9NYLJ2UdFRZ9JQMVjlcLNiHFhOf+fWguWCktyUxqAyY+g97IgB8aFMdnFgsW1HTuSJt
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr37898676eec.32.1798583317168;
        Tue, 29 Dec 2026 14:28:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm49241576eec.14.2026.12.29.14.28.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:28:36 -0800 (PST)
Message-ID: <77c0739f-8cd5-45ea-ae88-65b778966f18@kernel.dk>
Date: Tue, 29 Dec 2026 15:28:35 -0700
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
Subject: Re: [PATCH 0/2] io_uring/net: fix MSG_WAITALL receives with MSG_PEEK
 or MSG_TRUNC
To: i@dz.ax
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
References: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Various sashiko findings:

https://sashiko.dev/#/patchset/20261228-iouring-waitall-v1-0-102f3c6ab40c%40dz.ax

-- 
Jens Axboe

