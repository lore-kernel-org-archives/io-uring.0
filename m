Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023796;
	b=cGnnrRsxTV5/6du+UjsfH2uXnzI5j6FhhOiP4p/hTDDYclOGOi/CzqBP9ZYExZo96YRz
	 1PZwz7fsVuQX6ejxbDiK/1r5796rJMOiwaHzCA8YmURIN7Nn0KD7HZMjLJZWz+Gw+3+39
	 Xem/SO+PN++xwLgbxg2Tm6txtP41LrQnaYV77zB/YO38NYWRzWeNlgAVEI720ALUiD673
	 8Fk9BCXsEmEFxVERXcaw9Qv7RJt9edECchwvjpwHb7t/Uh6DXbjxCFth+MUCpRPGEvF4Z
	 dXyRxUQv1uZJwzgDaP6IS08qhPNkoA40hIETHhbLSpPbN0gS16WDbDR7hd0o3GDou7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=G+Ukn2CmhXmAnUppBvz27gWekOpxWl0KrQLcRrbhrAA=;
	b=2GggzUyfTlu8s/UtlUqipqMRcLMfGOPWhlaqJ3zgR66WI6oVovnNarklKywIn0FcfxXq
	 X83UoElYyP+aVunS4kFc/8W6yrq8qx4BH7jnrts0tYq4hg/1sS3fw0FxgvJPbgOeS87XV
	 Rp37bAgA/qav/QoGq+tfxt29Ont9R6OT7GeRaTaY9OkGOzn6a3YbXeDIUjxOmkZhzOsxE
	 pLGWm2T//vziESsuUt5nVs0aHsv+c7J17KIM1I+y1Os6U792hjlNFKQ/IuRaXowRqpe/e
	 OP8cuofp/CN1JI6HfcyezyEdiKKNWUdR4IhDribDCoOZS/hzpwa4npYjPILeFHQMnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wzUzUbds;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8905C606A327
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 21:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8905C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wzUzUbds
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1450470c88.1
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 13:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023796; x=1797628596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+Ukn2CmhXmAnUppBvz27gWekOpxWl0KrQLcRrbhrAA=;
        b=wzUzUbdsfPOmUPNQJNM5CHoD3vwoSIyFB6bdtCaWEM5Uvh3KO0TsZ0CAYldcOPN3SD
         24qIDRn/B1XCEN2uzsv6FI0+SSzErqOnaostD3NEK/ljc18G5mJYKxB7+DiV/BkgW9JG
         4viqckToKN+bJZSqLOMpkZL+1c4yPWllHJQR718fF1R9h7N1NJQGg/iBxzdjg3LD94vV
         QB8nQlAHjYAtrwdjMGUHL3LIn9VTBxVKXYKr9gF6a59+Bw6djM+1Te+xTFKQAZxlD38F
         RY+66SHb42Ms+uzta8aSsZn2pLo+Nza1u+k6koceeMZSFun/VlcdsIEPCqYpQw9RCxYo
         vOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023796; x=1797628596;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+Ukn2CmhXmAnUppBvz27gWekOpxWl0KrQLcRrbhrAA=;
        b=DTfjO1VJ+2Mra6IPBiGNbqz25LKgG6enfPHfMC2s5ibG1Kut8Z3Crm0iWBB8G72NtA
         VwI72T9uxUfUTm0WvoVZxHoSuGXLxSO5nR2lErS8gfEKcqPBdJjL309pzZcXyUyzjIPr
         OesGs8Zm64nLC1pOTcQ67RtS0+WO5FtAG39NjIcbIYkjyhJQ/Fa6dGIar9QBHjkfBwH+
         rhKmlz+GAgmeuBdE5h6Ed24R2WFSXAFfBZM1qfypgjBV9r61SnslnflcHnOyOuHbWJ5r
         JHizNNEYRwmDtL4WRe/lifxIWXmyZvj9uwVA99ikKnUffgoGDw50kK3fRCrq5y9ZpkiE
         8RZw==
X-Gm-Message-State: APuU4Z9XlAaB+9my2a3Is1zf1V6FjCtb6ZYA2pQ/kvYj9oWHQW65/m5W
	E02YqaJGXWmJ8o+cA7zrSRwSvXjGeyGwi2KK4AYXd3VFQWY94RhHMI9goFS9/vZ2rkIHOY0vvU0
	XO0Ur8AA=
X-Gm-Gg: AZFdTZf+ITlsKyZefmwXajCL98ycmZu7hTRlBPVW6ukdcemqoaWVljtQ/J/qmNYQ1dD
	7fOauK/H4Qfl50OxAWgRj6/lOYizqp5r5M4gSV+Pgjmu7levaBRbJy866pjQUwYl6Q4jku7Z8wj
	bV/FqRVJYELXNtarXHfjhwloNaTpfm7Kc4ZROBOc5TA/Wx3oMP7Ty/2pBbISvtPIquYRtTSU3Zr
	TZmjAGPGaYPFxpKNSjjRSAe5+5QQi2tS+9Zqbc6+qmVEn6VmnFZEV1pJd85tjyWImKsicGA13gq
	npwtJ/q8loDlvWtPopFt2VPcloJKV/LKwUeLf83PyizHU7cCr3eMArQDJeynQdwNT0avfbrUAEy
	h1/+rkXjMUNukMt6SutKt0Egc/pJmDo1oc9C2FsLWyXvTTQoXmSuPFEUub/0on5Igdd+CpRXFBa
	BxtsI2c1cr+4/KGYRm5+PDyLVMb920tGKZ68e25+U3ODYQnOnYcnEGcLAmxfWcKgrr4nK4g7m4l
	4TN/YYC3ghzuZ4/B2DVTvYhQXCoT8v70SUvTNwnSNmflwIt92NAhZrN9a5EDafWCxjbRuPA0EX7
	Rtn9SK4KSSLWALf/iDR45WMVU3gUbqpEaFNjNBMcODlL5tcaqtMJze+P/ZeYM8ltxaqkRnRvBZ3
	1Fa5kuH9fp8EIaHCtdf2p+Ho4zk0p7F5BZOyDe2RB41HatakN
X-Received: by 2002:a05:701a:cc5f:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1b615a21ec0mr2647657c88.22.1797023795505;
        Fri, 11 Dec 2026 13:16:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210160535.54513-1-zhaogongyi@bytedance.com>
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
Subject: Re: (subset) [PATCH 0/2] io_uring: address SQPOLL teardown lock
 waits
Message-Id: <179702379205.371922.2969055389195691621.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:32 -0700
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


On Fri, 11 Dec 2026 00:05:33 +0800, Zhao Gongyi wrote:
> Two teardown paths can wait for ->uring_lock while SQPOLL holds it during
> SQE submission. The first patch stops new SQEs before taking the lock,
> while keeping ref killing under the lock and IOPOLL completion polling
> in the SQPOLL thread. The second patch avoids a group-exit timeout scan
> of SQPOLL rings, whose requests are handled by that thread.
> 
> The original reproducer was run four times per variant on 7.4-rc6 in
> x86 QEMU, with a 90-second observation window per run:
> 
> [...]

Applied, thanks!

[2/2] io_uring/cancel: skip SQPOLL in group-exit scan
      commit: 209bfc2f7f3122592e27604d205901eac9803bce

Best regards,
-- 
Jens Axboe



