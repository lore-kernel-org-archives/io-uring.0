Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798861582;
	b=EbS1XgVnOkYD7aQPLzYi1O+qoCt9a6vcmTP/rKEpdbGdm2EkwA2LtooBD/g/acWpWgyJ
	 92urWEevVNq9In+8Ti/2MKm6+aW+YeJxPCzbBI/Vuylreq9E65hFEVGyS93b9k7MwQEpS
	 o/CoaQn5ZjnkvdR4Gw7LMGWlYoB+KfQl8AHVCBsqBZFoDBR03DLJmsvGL2JnCFH4DE8CG
	 HwjrWVVxW2lqm8RKXLaxrm13g6r7qpjm0eGx21Zlf48mIuB8Fhm+6TKMggGhmRPNQq5Gs
	 nNhqDQC4g057tDAAKClhGjTyORtiGLlana3jP513LnbgA5HG1fp6Tk+R2C/XqskrLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=QZV9FkhyLTJd/BAN4XE3ZewbvaFq94Hz2fQ6DeujIQ4=;
	b=TAYWYAPaEaD45p1rEQE7gh8VSlCvL091pZzC7+95Az42LnXixM31+LDwJtM2t6qhUAXp
	 r9yDJ5Fy7fH5nfqVn/BNpA3i6YEsLZaAMCaotA9BnD47A9iqf4rwu3XT5O0AN9jNOqqy0
	 yKos7582f12f6ze27FLucv9nczra/FgnAwKy9mIUozToO1bj4GgIAIxclZxMdBmeAH9cS
	 9yOOlstcNqsqYUUvh8ScRbZeB4ums40EaFbOvYtpoXF5VRW954qbsiuJU/QKZrry6yu3U
	 BfSHIZvETrO9HKFBs3SA0oandX7We8UF8zb7dl7OubU3lQSt8DEnOlRDbzWs1greQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VBWcE1Pm;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46702606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 03:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46702606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VBWcE1Pm
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso838580eec.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 19:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798861581; x=1799466381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZV9FkhyLTJd/BAN4XE3ZewbvaFq94Hz2fQ6DeujIQ4=;
        b=VBWcE1Pm/b3aRav1QKJGc8p8GNANsgwJxgtHAmV+zx4Gv+sL+TFunqVqaWwWbKQsau
         EeVy2XS+vECDgxrkY2SrHa14bTMIW1N/dkOQnAKy29vIoW4uTDvWf2PGVg1P8jlHFm4N
         k1A2D+WqJJZ+10ADvG91/xj36UmCjPsNMM2rkCWZqTK4V9VUJsleWN0NXp0TCfakQbyE
         YfefiKT3PwZAG823Nzi1Qx1HYOK0UwAhNMx1ouydCuBcxRaG7ax6fHuyfmHPaUj8UeQh
         M6TxmIi0gSgJpHTcZKl7qSwwN2vqtXj4Ls21x1n6v17BaIUVMMkMMWXuVSxbM28Cl6YJ
         rJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861581; x=1799466381;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QZV9FkhyLTJd/BAN4XE3ZewbvaFq94Hz2fQ6DeujIQ4=;
        b=C9b9IQyrik9q0FtzOm4RBUzZrwznDt7aTcRD5wA9aQ2NDFRqwU4AOGuDHCpQl2Fu0K
         zsyb0/NZ0HUF1S9q3sl4t5lH8qv55zGcEfA0foH1PNwqHS+6vLiuqMipI7YY75/VaMfH
         tFDFpB4xwFEMAjfn5xCpJtLT2R6V0BE4H/P7bVZAQxjbSmTjuXaEomIe7yN7VZMJNNkV
         j9nWsrkNXXYT5PuOObOXglNIx3fEc11CZPijYn6B3c2WHWbU1jZqwOsSJ3UEwDCFeW3c
         aZPWElJhiDxjTEuEvMeaB1wTbzJivSVrN8ijL3rQxZSd67bvkIuFofLWqp1pozN8GsUv
         0bEA==
X-Gm-Message-State: AB4q+uEp8PbxNIbufRwwh7eIlop3iPLwq10xRwpaJq3F342u2IntEITV
	epu6kvECnEzSPQUD3jr32ZmR+JEhQ7uTZ2blyDCybo6jSp0KcgmSWklnCzsogXU08ZHrjzk0Ux0
	5CkmuEBI=
X-Gm-Gg: AZFdTZfM8ZG+CY+WkQGYPAqaHMcYjiJAiICeqdG80FKistXG6hwSJbAxEvbPJi07T9b
	wyznRWcZky6eWExOHIlQ/0tVBSmbYd52dy3pf5qxlDNLupasFtoE6Tk6LLrEjhH3X5hJZtNiUVk
	YNYBkG4qVyUvu/jF3xkIeCD3KJRf+delusc2dRhLtxu2QAwwCoLccH6nU2OZAW2BgsuBCYGp/Gc
	vLysC4ZsUDUQWSK1j4zmKMs8MiuiyW+QAS0VzC7lDYkzkbAJzDK0WnT4E3YjP7vdRLLplklSzWr
	Cjar7dm+salWtFRmPD7qDDYnA5KIdjX9AHzXG+BHgX1Y5fVppeMQYtC2cCJWWe+N05YApJVQmGT
	i3B5I2CMdhM3Ig8xYmHNVDrUm71R6z6vqQRETaypGzLKAyDYCbVE9ra1QEkZHkQnOx05SiY4SvX
	XKdx9o5w8bdVO7caIxtgLtSOPShmQ70AMYxz4+VBWN4SM2pgpGIs94sGnCVv0+Rhw9nAuzapho5
	VAOLs8FGRwingSODmgBsGwABGSHPotNG6FV3N9CwZz0spOCR3k4+U1MHrvu7HIocvWqK9GHT4Gq
	+ENEpMze3HY3EE1sOq7AAP/vctFdvjtWG8Hb8jA870KLRhAQZxGwSJFoEAFX0aNITUXsnKcSpR0
	8j5gqO91V0ulgpAc0e+LQO45o1Mw879ok06UP4teK505bghk4NXpHdFF4uLGaxzjKIvFhN2c7
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr49287833eec.14.1798861581215;
        Fri, 01 Jan 2027 19:46:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm79983621eec.7.2027.01.01.19.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:46:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Tianyi Chen <hi@tychen.cc>
In-Reply-To: <20270101205149.427683-1-hi@tychen.cc>
References: <20270101205149.427683-1-hi@tychen.cc>
Subject: Re: [PATCH liburing] test: exercise CLOCK_BOOTTIME in
 timens-abs-timer
Message-Id: <179886158065.607027.13335640605490745030.b4-ty@b4>
Date: Fri, 01 Jan 2027 20:46:20 -0700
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

On Sat, 02 Jan 2027 05:51:49 +0900, Tianyi Chen wrote:
> timens-abs-timer only tests CLOCK_MONOTONIC. wait-timeout registers
> CLOCK_BOOTTIME but leaves both offsets at zero. Both tests pass even
> if io_uring_enter() uses the monotonic offset for every absolute wait.
> 
> Move just the clock under test back two seconds in a fresh time
> namespace. Using the other clock's offset then makes a deadline one
> second ahead look expired.
> 
> [...]

Applied to master, thanks!

[1/1] test: exercise CLOCK_BOOTTIME in timens-abs-timer
      commit: d4aad7d05b188e01942e815506a317dff145719d

Best regards,
-- 
Jens Axboe



