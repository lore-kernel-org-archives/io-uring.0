Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275897;
	b=VpiM1yaFHdw5E0Ak7miJ3k3Qx0bXUDnIylTAGDjC/sQ4MpoMUQPrQlUYje0q/lEr/wrH
	 I6zYbANawNJEd79CBXCo08zsn3TVNnh+6ei7z49cdIrofW+qLdzxqXnzI7kSkHrgyHMun
	 yT1QM/1PlEdzCRuQxN6MjoF5lYyIlO3RM8NOSfExCYldTehO0e2nlU5vzwINEys7nhk/7
	 Z5rmOC7UvhcRNg27iiJnrIObaMRMRdl2iwSarMLejSwD59YXrvXVuauY7bFTPZv1TPr2U
	 NkdZ5DMMG4FTgAiNu4zqrbFEOapVrt6MeEe3J/iAQTbctB6vgrmxtAlHGs5YevOjIhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
	b=IahN9FrGXuZD/cQ5GtTtjuB2Jyqg/Hnuda4fhFk0nRdWt2BdgyIl+hLQIifxUFOdBg3J
	 J852o2O+aEuYgs9AIqOipeS/ZVYCouYCv3H4pLiFY/YeeTecm2fldYp8edBO5HOnr8ZoP
	 0JcFFZmrsv3UnyaDSx7Q+4d/7AYLTkQLlLUDVIafqlSvhfoH1aBGoxYt3IopkxeJWICjD
	 Sgs0KOgonhB3C5AcdcQ359XEadwfxfhGZYbr9pHv7qYgzVjkXHPNz/xrObMEYgIh/DuhH
	 eC6FLjIeE13t1bUH2hW8qjFLkZJkUCP/hVk/eISq78LXgNg320wjiC/4RGyoGpt2XDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6A2606A31D
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e9316550d7so1098688b3a.2
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 11:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275886; x=1797880686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
        b=cxXp3z1r35XTyI4XT6Ei+MPFEPW2In/xagaZ0VkQlTveVZRTFEAyQEu58bKJK6GW3U
         QkvT4Kdh9qbx+RcMqTeLd3E1xYG2+GK8DRGRW/YOiwLu6SCGTahChZvvSr6N7Kon9Y8i
         ruZCQ/TB/hW5q9qUpk5I9lu2hBCmWZyHgcMyUkTeu8lh5EeuGzrze4b3+85Uu55ZO8mQ
         VTQRQWLTwebIg2l/LNVRUlEYX4pl+Q+IG9ZiPyFouGs1mSGRAjeWHQqSyeynm9uGYtV0
         zk57KmWkqZOrMJR9RTgvTzgjliFS0DLxlNte3Da2OPx3lDDuSxdBLhK440Pij3GNktGe
         twxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275886; x=1797880686;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
        b=hynDJjQyciG7FV6xw8mXb+H/uFNyXlUYI3/LHJoo44bUkdu5+kYHMTqnxw4yNmak1M
         SGQ4RSxTk7F0zdx4qkL0Zl4TqVxWyB5nvoPpG3p61C65pk4x29iY0ai/KGEPmcIWHnhC
         zvViLcHEjRvyN7HwxJyUuIJZpUAu3RjClrsOV2nksC18DkRXMwcIQBQZF1DkB/+X5w0O
         ToApW5KgsUfqq6i3AI+NmvK9QjADUPFCBJjz6SruZMZN7tLIbPFzxLGyto33JhjkjaWV
         0EpAvJclf/A2LZeaPK2ujHHYL8XEneaUoei+Q7VsIVXlgv4tDvNIKRtYDfm7plStQCyR
         sTug==
X-Gm-Message-State: AB4q+uEeXSOuAifP11wpwZn1Z40fGvFg8+ctjPEPKrO32sa3D4Xb467T
	X+TeeATV+v3xyiYEcdLlrmIqQl0Qvq7Lt3y8eI5E75XR7vRQqa9O66Bo2WjpdytZDPc=
X-Gm-Gg: AZFdTZc8xbuHJ1QhxZgnKLFs7pTKcs6e8P0xTlxY10elpR+Erf8fHKBHm4UaEQbeGsl
	+KjZhi1d3aOw6tYoIk/JcX2rNmLVMmGta0irrSrOjkMpjpQOdjOjkqjVO3xoiUpjhvHsQ+6puSs
	y+fi57SC21vTxLGDYNTVAct9/3K7TPTM34GxcImki8xfQ2whp9rCw0L9wisqJPt22urDKyGDGm+
	Uex8XOEjhAV/ZiHf8/TWVbR2k9+XMxxiBHkpk1bJ3adenz33Lv5ShBWZgDT5elPN9E84OKstzaq
	lGXRLTnYA5rMzwLIfyRkcFkkBIF7udsJoQtJDJYBcmJ+hSQv2oriED29Qwl9alTXmLetXJIK/tD
	aI8HSOnC6kLq4LN8tw2BVsFOxf4uuZO1ctv/TwhEdRcEDOIsUVTe00gJCAJsBZSS+MRoGR8JHpe
	OPzTy8hP7ubl+7Siq9pr5TIM47H805LI19X7SN838SORCUTPQ4qipGJ4JCGsLNrok1dyDWq5Bfw
	Yp31vnUEFlOGIH+tO0eWRbp4OpYX8ouN4OFjIWbEGIZCuPEtdLHb08ZvNnWUCYG54z11Qf0LIOM
	al9IfxOheoUqKQuc9T7f8CVNwVFRVOqeKjLXEdotSFC/MHAId/JIrII53u1Ek+5NEjWYHBX8rNb
	RUzP94TBR54elPS0xvngawSjtzYpjfQnb9Q6JqFQClp+SBg8i
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr5192476a91.27.1797275886025;
        Mon, 14 Dec 2026 11:18:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b558459sm1223321a91.4.2026.12.14.11.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
References: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
Subject: Re: [PATCH v2] io_uring/waitid: don't copy siginfo on cancellation
Message-Id: <179727588520.139483.9675752484488909643.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:05 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Mon, 14 Dec 2026 17:05:38 +0100, Tomás Senart wrote:
> When an io_uring fd is shared across processes with separate address
> spaces (for example via fork(), SCM_RIGHTS, or pidfd_getfd()), canceling
> another process's armed IORING_OP_WAITID request with a non-NULL infop
> pointer via IORING_OP_ASYNC_CANCEL or IORING_REGISTER_SYNC_CANCEL writes
> 24 zero bytes to the submitter's infop virtual address inside the
> canceling process's own address space.
> 
> [...]

Applied, thanks!

[1/1] io_uring/waitid: don't copy siginfo on cancellation
      commit: 12dd1aa827e4273f4305ec541bb71225b0990f70

Best regards,
-- 
Jens Axboe



