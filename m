Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582382;
	b=RYHNYswaM2fhSXITOje4zAEThkAtfceNgHMHdH4fWYWfoFOabe4Za7ILqE0B07V4x/nV
	 AvtsA7h8k/Z4QWBOUbz/1eAw70DoPbHl0loDePPly0RqxM5R0c+g8juy2EmjxJ821sNyE
	 iioF35cZseMAuKb5xIUkwDqvtyamgAHO/rHQbQ4YG1yQUwOyhr1mNtZnhinjqGaIlQ9k9
	 TikTOAE+pkvnQ+l826P1tO6UZzyINhW1N5Q9tKH8QZ7v6DJdKze9UEFSK0A0bTNUcC4fG
	 Ecdv3RU0EYNdTpRad+eDtmZ7rYt4Nfsre/rDK7tI3baQ+NF4Gs/pUdLDmKWyCs4sKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
	b=DPnpaB9BQBIeJE4DxLRwy+cE61JnTLKIHPuXht5dG5NWO9ruXef9imdMEVmawTuKGaZz
	 5eFEgOO4iRIMLMECXl2iFYlEfnRrK0ycktwE5K7/r82L0RcMeTz3RlpOq++FsepJUF4qd
	 7LVzoaOds/jSb3caoyJRTnSfeyg22W9mmDBB8l+OnX+7XL1OWEkNGDt/G+2eGWFSIGkGl
	 scOsCYP11yaciUbbgSglEMbcoRKuS/gF0uFsSTv8Dsti5N3YKCITA9VuqGoGSGESyFdhN
	 NFNfCd1gWPUQmsJIRejiqiQUxk8AOcW2kLH6m3Ez17t7YGkFZHMGR/LoitLnonOzTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RT8lT5iL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72068606A690
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 22:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72068606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RT8lT5iL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso14630227eec.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 14:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582381; x=1799187181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
        b=RT8lT5iLDegj0rHffv6gJwtymnEz1MFBPqjkA+ym673/Ymxs1gIZ9NZlQmo/8TL3FL
         thX6VPKAIExv+OS4qrrd2dX2Z2c2LlwI/qo6ZseSA5ggcGr28JR/tKa5L6TNQYMDudp8
         hNL3a03pvatfwzNWRnkfX0AnT9SPsVguQ6bmhVei5rJnvQi6QS3dZ2DD/1LOsgotrsxZ
         ZIWrQuN2WmhpAI8Ygkw3In5bDNrkdP7yhwxHnGjFFR3v3028Ciwm48qdHIH01v0Der1F
         PyiRMFKYesWwvED+DhHQTcOp/j/+cJElIN+lOmuRTkS0PRyocPEi2BRosRcLpkL90qBx
         DvBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582381; x=1799187181;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
        b=YJlKCDmnPPGKqXMM+qMkgeNCqz3qLEh/GtR527VJoPQhnq/FwQuDG4NDfoejPqze2U
         cI34w2J1XpRBvO6R04fWs32eL/QhHB+XXBUKO01OAN/C7a6kFD+BUMjrDwM3zIScQS0y
         s5URAcZejDsie11gSRn6RQ+Q6bwS4qzmJvy36ANZABabAa9cQr6JiKI/Gy1h6+L1CxDv
         tKr7SdycjGf6w9FNhS7wq+EtrIx9qIGmPCZ/2bEAJ8G2h6d20NQNCSzREzejGUqY6eDI
         ToBOQBCJyVE4l8Fc6TvvgX2tWOo5A7ySxlPUUntzz1LkHmFtyHyBvbQWzOcIvk0afduI
         bxxw==
X-Forwarded-Encrypted: i=1; AL+hErGWs382fCsk/1c/Vitr+CKTnFQAIFNrM00Ayz0cWpQ78PM5B6dsy7FON3yfEE32VFhvPoUHcw2cAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrKs+1WiC1RrXai5tYLETwEvvILBYMZ3aon9z4J3+ggVnAcbg6
	EvFZ5JL5l2lvoqsqWLO6tkYBNMMdm/lCMup9fIhw+9TTYRigtHtfWhpf85hUtFkcseM=
X-Gm-Gg: AZFdTZe3uaicMebrN13aog8F6icRe4twOI8hSqnTHxLk1U9C0eimNyk1i4bf96uH3kI
	W5EZnImeJxU/IFq3R8fvYgjiRz+OG77k891zGRzS7OlRwZKZwqJxEOVA76wPuwclK5Df69WPqw0
	ypphvkm+R5FtFZgzKbXU+RIad/adNb+aZXlurCPamOYvUSJp5O72Q1yGUeM/7eDKVDnbzfFmpi+
	OVSVHyWt3TjNhFYb/vbRS4KfXXCcSaOX8jJ7iD13KFn1Sq6erlZ+9Aw8y87Lq/S3kqEWGWCLgTm
	nEVnyWNwxLI7Y5VYavq1HKNJoeo1NrWd70IxxLCaG1cMEzq8WhdpvuoPAR5VmqhcDZp6t7rCCvY
	+4rVRfd5VDo7mLimHStLbH678s84Fe/17gDPSQCQqWqyhKTaDx+fjnBp78jvtbjYv2g3bGkELjM
	KqU68PNKV81q9MsUE/EQDJ7CsaIFH0i29773C1FudEtgUQHbHaJW9/pVZxTISY5m9ZcJwUMiMIm
	qzvYIv3qtlp2KphIQ23zVxglo0nXwllQcHz76JfOlEZP3rt54XuG7/Nx8/cHNBnaOrRLF6IZZb5
	DBazB/ng5TPtABByUvq8/7Qn3LGZF8XGR0Ivh40l3OfCGVssv+XzBxbPDVE96QgYaVP9T6zV+7B
	Tbifl/sP/a6P+QMyiOqOkky+OsE8raFWfFC4rMNgz7pgykRuzBVg6a6fELvSFjYnF/3gfOQuw
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr34512205eec.6.1798582381359;
        Tue, 29 Dec 2026 14:13:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm63048518eec.25.2026.12.29.14.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:13:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ardit Dulemata <a.dulemata@endian.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com>
References: <20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com>
Subject: Re: [PATCH v2] io_uring/sqpoll: fix unused SQPOLL thread spinning
 on 32-bit
Message-Id: <179858238052.82088.15319003859215101111.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:13:00 -0700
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

On Tue, 29 Dec 2026 16:57:42 +0100, Ardit Dulemata wrote:
> io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
> past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
> an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Applied to io_uring-7.5, thanks!

[1/1] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
      commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a

Best regards,
-- 
Jens Axboe



