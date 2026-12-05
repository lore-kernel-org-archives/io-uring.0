Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479233;
	b=w/BXQg5DQey5VEVU7wCkuyyPq4vntZnw9T/SdKnTtdoPu7rBO7HEUeyKOWtYb6g47oCq
	 62rd53V2K/Ud18m+0+5Cblb3JSTHP+vlCxkwNaZ2ST5OzwJgUh+tgu4ZBE9lnqdFdPrLo
	 q4msCg8XAy9ljgFWbFirZ+Q2XNcWKeztT7zyF3/j+W5VmJ02DjpvX+YEtCD3aXVg9+MBr
	 r8HbismTeRdw5PNNFyvDsR1dFxshGFCCdAVuRFqAR2Vz/eYPnEhjwPVnJdeesAffgkFVZ
	 7FdIDUp0VGGufmt7UzkUyR9GAChagguCUbkSrL90pI3HzpBKy/c+DLpAz998uYtoY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=naosD4p3UlJIQkPd5j/AAHdPCIcz9BfUnSf+7lNHi8Q=;
	b=JGlQCqrkvUSR8fmh6Yy4z/An9Ama6pbfxqmrfbEmmwLWVqibB1RM67z/mPrHvWfmJ5Po
	 tEdjM2M0YeZDuzoGHUx1fm2Kr0kniM8xseT/BxusBUw0bOQNWSYqBDTMyVTe+TIf6f6xs
	 75CreHPQUXwLTqokiLE3ZcFhw/SodFPnFY0yXHnO0Uzyqyx5/IeRYZ9+pQCbw36+Sbbvl
	 k41w5fRNMXPSKEvgRXTDA2iil8XnkISbwj4/arzjLq7w2DA7zpM7ri05ZfdQ208SuN6xa
	 ia3arUzNRul2WoPvZ2GyB5NItYH9dBf43USuYoD8Wvd64Bhp0xeKYtorB7UsJqhn3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jj4WxRCK;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5F7606A32F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 14:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jj4WxRCK
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so3878558eec.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 06:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479231; x=1797084031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=naosD4p3UlJIQkPd5j/AAHdPCIcz9BfUnSf+7lNHi8Q=;
        b=Jj4WxRCK1ey6BSPo85JY4Fgg1EmfcIvvsF6csr1yxwZw8mYrrGDjeSNaLC7a38SNzW
         3p7aBclzIMsuZhJ7uZQXMsxIg6snrbPixldqFQTKIed0Q0pgLMW0lnl/IGBTerpkjPt/
         k55qmoK7VaMzJFTS0+PZRv+9Uaa6+LECY6KVCPsYFdAiVTJ1rNk+Lhl+NXdfOFTSrcR/
         R0vr2Zjr6+AqFQhRzC6AD7LeN5a0/hVNon56PmOe7SVxemaG3jH7f4kt3uOyKKiyAWb7
         rcGdXufSmvTEE7EVi/s0/bGye+p1s22+el1V+tvIL8fuTDuxBqdT4fIjDd84sJpnp8dR
         4uig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479231; x=1797084031;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=naosD4p3UlJIQkPd5j/AAHdPCIcz9BfUnSf+7lNHi8Q=;
        b=f/Z7kPvUe6IyeCfh5mZgSRnJJfjaXJmo7gityVKyHA9UivI9myt70QfxamTqtNI/pW
         F6178+3LsBsu51bZg1hsfciKGdr3a1c8vKTR7r6d1FDmWgMVPhPNfNVRHyFvCq7tvC46
         5z5YS9ZX4ohDkEKeAKbhPnPIPldOBrld2Iaa090DP0IldnnzTyI8dVDK8t40Ie6bQb9m
         q0fi5Zi5AgV+M2zbbhBgdnUE7toVr/OFIYrCw9bcuVZ/YR99w8NYN9UmW1KZ8b59Jzhp
         9V3A6fYLMaA3KpJm07HcLk0ramwToHgBiNbXJfCvcLvFKvjWoOa7rNDr02SunYw1XLPg
         KcAg==
X-Gm-Message-State: AB4q+uFjrqM1IGu9hPhCylXchVMMXZbvXi2KW6NsayZVcaarMOUZ/3UX
	+nWMl9qFkshslwJrR5UbsQwHTDRVRlSTeBl2JdyMkd+WnUaFqc1vrVay+o4fOb9Vw1lFJQsBNKu
	lzmM/oms=
X-Gm-Gg: AZFdTZca6ThETZqYXrRy5DL0XVVox9bqHL9f735pauAqrc/vtRC6bpvHdeL1fjI5R+X
	We62BFOW02TGUvo07a25B2Q2k6gzxQmty9Yea4azZszjN52WCKjhPhVMAtSiFbHsJmXDuDrnJp3
	3pUtyjC804+UE+pIbvjWwMU2buRhx2H7nPldzA/4/XP73A9J1UX+1VO5BdbjahdgPiD2/FYMG8n
	cBHE8oYLTb6v4gD8WyKWzuDHbtQl2M+CDRRs6nv6UbRRWuyiHPlI42KiIfv6d9DeWvHknb5rG72
	nm0z4YIzdnX2gtVC86+3AO3J0+FcN2Xgw60QxOTrwGq4CNYNT30m46VO6bXng+IPY5E43Qt5AH1
	1733aPE4B3GCQ7szOON0NHXoiQqyd+MpSJFKZzscIpRs+No1pJGwswUPGBW5wQkrHZo+hvUM5nx
	5wpNPohBzXzuvma3eUMhqNzvDCjfGhM//Cux3FPYfaQ/LkxDDx9rBK8VUHUr8uvSM/qitCak9xH
	z2RrjhoNmZ9UNl+AaFVB6dWtXtwcXr3+gwnd5g3yzOmjCZQc9I5A1A/degk5znFj/SoNhHY7ths
	LDn07y0W911PGpFHKUGwWgbVj++ZU7zZbCXu3DUkqSN3F+pd2i0P8PHCqtNhts94ZlqdZMcQtm4
	kA4CyENdL7wggf5/7LOEaWqr8CXnuIRg5X+9IUicGlBP5KWvl
X-Received: by 2002:a05:7301:4d0e:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-387521958e9mr4942246eec.15.1796479230544;
        Sat, 05 Dec 2026 06:00:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm21535559eec.19.2026.12.05.06.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:00:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Shawn Shao <shawnq1@163.com>
In-Reply-To: <20261205040843.2911303-1-shawnq1@163.com>
References: <20261205040843.2911303-1-shawnq1@163.com>
Subject: Re: [PATCH] io_uring: enforce task restrictions on blind MSG_RING
Message-Id: <179647922980.10280.56197048516520710.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:00:29 -0700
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


On Sat, 05 Dec 2026 04:08:43 +0000, Shawn Shao wrote:
> IORING_REGISTER_SEND_MSG_RING executes an embedded MSG_RING SQE
> without going through normal submission. This bypasses per-task SQE
> opcode restrictions and BPF filters.
> 
> Apply the same checks to the embedded request before sending the message.
> 
> Tested on x86-64 QEMU with CONFIG_IO_URING_BPF=y.
> 
> [...]

Applied, thanks!

[1/1] io_uring: enforce task restrictions on blind MSG_RING
      commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b

Best regards,
-- 
Jens Axboe



