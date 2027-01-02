Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908745;
	b=LOWcX/t8+kKgKDNT1XNqbSv/uk3yI1UiHtVePNVDUuMtwRr3fEiXljzVANPVboLC5qE1
	 xDEvIpW0dcGrNsICYm/QnngMbeJMc3X9ooo7R3BgRjGCk79PxzJpnpkyBCvq1wzPeKQud
	 rLidecuElS6SvKzqtmrmsFUQb5UkF3NylBpdOx9iyzugBQOGwcjjfuiJ/hQ13hjHF2Ee8
	 /sjixEmxXd8/E8ebRPJbKINCvkSikbCChTNiYKqNjl5M3J28VIF41BJYwY6v4lpslsr2Q
	 T660q8lzZ2Cj2ZMaD665rc3bl6p58lAE0ZRIB6RPqS5yEFeEP3u+b01xmTGhhSFR43w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=owq1EfDvN3bihZHGRJH4h2IjdGqXd2QLNNtqPfIeUa8=;
	b=eJn1g1LntsIHPt14MTi2K8lD4egdwTQYthO5Hsr2q663Hq7KQJhh91ZSk1OImLPa6oRP
	 URLl/EhY6VVeDq8iZk9DiC6ivuzc3GuigpfPPrB/uNr6bWB9UgJfJz7Q1YH5YXI+Ve3r/
	 6CyRznDKiwV+oimPyCnJXZRI4Kiiz6IhNFhBiBaWKD6EGI/xmCS+S/42m/OjZ3GGOVQ+7
	 yxrBjs+pp5q8S5yu+xD3pZ0Ztg1Xm+EGzv0JatffGNEkikLYCXC2sFqKDJCyqG503jdpB
	 F08D0B33uTR+jEB3dOsoY52bMap46aAEIDTSdti1nII0tKcIjYc/YX3gwcvm2vgZdhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="LDJ/Z8sF";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BECD606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 16:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BECD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LDJ/Z8sF
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso9343720c88.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 08:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798908744; x=1799513544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=owq1EfDvN3bihZHGRJH4h2IjdGqXd2QLNNtqPfIeUa8=;
        b=LDJ/Z8sFg/F7mhNr0IuMMMzJF141+fwOXNCzUPj3I72AbEQp91Te2UZBDzqrgeUW6d
         f305XwQVrZnh2ALeIsSafIZpPof7eR9lGLZcVZcqQ6kzz09APcCZrTaEPfpvsgf84KSG
         E+PLSggSsfTsHR06odCAZqnNgSWry2DMpSvL4U9REpYnJlJkZ3keRNN4qxD6GHkPKW/e
         pK4IUXZt9vDBRjHBvpc3NFi27+IrKKM5ImFlnTuOvApBPrIy2nsyEaxBzY4OIaQEz/kU
         WuHr/c9c+zI03TTnSYg7e0bIW+dNboKNJ4RU9z7Pl7weoqfeEbjyHtNQ8CvmA8Cr4ILH
         qh5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908744; x=1799513544;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owq1EfDvN3bihZHGRJH4h2IjdGqXd2QLNNtqPfIeUa8=;
        b=mROrcOtebGFhvtHOQEtBtoxM9xj6m9uNVbkSSsT71kDs9sRA9Oadox2BaScRDguLmB
         ZQh+AFxtkQcu/Qh8hVONVzivZEx0qL3QnykOSkmwvaCsHmQmrdT2OTnHa6/nTkbDVFdA
         2PVSVHRdbYEFmctrfzvrz5jTVw3oz3Rv2AQD1sygMlUBZMAS/H//B42ZkyBeUywEJ9uJ
         ym9cIMfCpoz5Zn7WShiPh4gE0WkmPUzAz7wTEktVbLIYVIBiCP7gqWHulXR6VgZsQ1q8
         mSlGlnzbDkBTAM0PeI97Ouocyre/kX/MMa/yVjnaj4TiHLXPRQgqgE/dOwfyh7kAycXu
         eXhA==
X-Gm-Message-State: AB4q+uF0rVNCCjP5z1febVeh8Pm5DX4B8YROcMJitXlBC8fw66sp6mwp
	BESsUpnf3NQ56jU2EX3cv2UKZLWqHkDvep27bhZa1KAdvrKqBZft7/BtJmnFliphyZI=
X-Gm-Gg: AZFdTZdi+w0qpzwTcpDR+wQxMNCHPs1APzWEEbT5Podgq8peUDnC5CIBMkVscr9+VDT
	N30tbFtm4oPDX79ljYvdxoFlXO47uEv99pt5cxSxenJOfeKEAabK1dXmf0pj4p1siOsezBZkl3y
	hDzwFVpik3n28sHnLgVFO9AJ+IEV0zmoUduyMIwX9opsLUNgyuYTro+gw4hb9fMDX8kLgLJiVre
	NRYBodYLvEDbbtppp9JWQL4nrCAFrz4wX8nlJpRs7wNKFLg4CIBK5KW2aDLZ0ueBvMvizP6TNUc
	8wSAV8x15xyxq0cqUOFDeePYFvH/5ZOab868FtMfm1nYxkEGBQOHB2mpN65ZdE1F32b6ImHKj5E
	VTo7LIp4LJ6EQPRCoYcrOOCAINw5zLoly4jnlu6hrcq76ubWojcVwdG+0lVX2UIx76+dqRpq5X7
	DmMxQmRhcHxE14+4aZqgjXtKXrZHTTQ0F1aX2R4Yt2H/9GPUJZsUfZofp2DMZi+PQqBAOjZKui6
	Da3jLyMw3RH/nj4ej3yKNYKaIQy+1XSSz3Nf/QDt/kM1xa8Dsc2o3rE5ybXPpycMETw1vMYXZuG
	GGpVUwI99oQ7kuQt87dwHXSDwoYPb/H1K7ywmoUyONK/FPnNoKrKeRCtzJrxustP0C+/A2hqXOZ
	W6ZvARNySQE6LNP/Oxc8MaxMhin8Sf2ce6rcKEflng5A7KbS23c2U42MLpwY6uqm6YvMGmBb9
X-Received: by 2002:a05:7023:e61:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1c9b8752e66mr35129961c88.27.1798908744527;
        Sat, 02 Jan 2027 08:52:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm142553687c88.11.2027.01.02.08.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:52:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Adethya Srinivasan <adet383@gmail.com>
Cc: io-uring@vger.kernel.org, Cheng Yongkang <teel4res@gmail.com>
In-Reply-To: <20270102103135.0a8695abd087-1-adet383@gmail.com>
References: <20270102103135.0a8695abd087-1-adet383@gmail.com>
Subject: Re: [PATCH] io_uring/timeout: don't end a CQ wait when a timeout
 is cancelled
Message-Id: <179890874371.645801.10657967978562476150.b4-ty@b4>
Date: Sat, 02 Jan 2027 09:52:23 -0700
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

On Sat, 02 Jan 2027 10:32:22 +0000, Adethya Srinivasan wrote:
> Commit 1c8b49851543 ("io_uring/timeout: count cancelled timeouts in
> cq_timeouts") made io_timeout_cancel() advance ctx->cq_timeouts, so that
> the -ECANCELED CQE of a cancelled timeout isn't counted as a completion
> by off timeouts. The counter has a second user: io_cqring_wait() samples
> it, and io_should_wake() ends the wait if it has changed since, taking
> that to mean that a timeout occurred.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/timeout: don't end a CQ wait when a timeout is cancelled
      commit: a6f97390dd80475fa256e3add1b58f2cfe28f67a

Best regards,
-- 
Jens Axboe



