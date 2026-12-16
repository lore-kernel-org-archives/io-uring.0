Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386317;
	b=AlxRYwbPTS7QPXOUdC9RXKGSEEiZCwhkI3Ucx3OmmmRD9SLV0tveVSpER8hPWogMviog
	 QNcEoyqBSjWX3gZc1ahnFXYh1nN2YhpH78Y7YMAPuPma3HHd3o7Z3lzTa9jJHjssvb90M
	 CfEflMqxUN7N9CP/QiaJPqksv5zYJ7EM7ljmTmPDLuggAD7sCHZMVNirXyeIQ9QvYIyo1
	 R6xPypWBLOiCgC29gI3Lk5XdIGTXCW9/K6dtSj72k2hhfJy1g7GXcprpB25ghDIz/YAak
	 zXnJRSdFkNAo69HD78DNfZvQCebS7Sp1k/GQ9VvwpiNad6DyQBagkAyZZIeC5CdU+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fsswcbwOJtwp9mY+tteeVS9oKp0UmcdzwvuNmImALhM=;
	b=A6kru7U4mjdio7voktPIfAM8sENYH9I89EJcpoDAmdHnGXSNj0CI8J2UYKaYysBNRSTq
	 86zlr3sourpvUjVwuqvp6Z03VCsO/yuIfJUXCbXB7Gc5hpOQt8crh3xO/4cVlU1n92+bK
	 IBHw0C8lCX76ETHG33T67b73bJG24DJBV+JqRNG3mXHJjzhcpnWw6JTm331ZxfzjSfeeH
	 yXo4JgJWyLlqrUIjqkWM3H8essbs/IHD8BmshTenX5BUBJgXH1VPpDB2OZZEn8VXzYxvQ
	 O5+ItmuKu4cgMMAQRlKwRg6rZGPBT9zPTqeDQIIBTJ+Ra6DPrFBiMrwRLmd4nlCceHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg0B1dl1;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A09606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 01:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg0B1dl1
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so3349561c88.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 17:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386316; x=1797991116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fsswcbwOJtwp9mY+tteeVS9oKp0UmcdzwvuNmImALhM=;
        b=eg0B1dl1w7h63N3UNl5hr8BYuRB/l/AVvagAsRt2Cq5vt4Y2DRW3u/POSQvzY+xetu
         uZJOc6V7beNzURohpBIDUBQQnjFjy9xUw4WgCeyY0lD9GfVR12yrdRiH015iLYBjT7Tr
         EZ7yQNKDeNd4tscwJHP+5QFMGug1/SvfhX1k8ula0LyWOlRaQ03cnKEkWqv1bUCE8i1i
         jVj4TfXtUz3olMnz6oc+KnE0YZCsNYfR3AiqikNX8B+NE1FcIuEROQwhWnj52aHbbVKK
         sIIeldjPhcRaQ7Epuhu/RcdQZ/Z29b1GxFAyzCQLasCSrJ6tD34Xeo5nD6OPWwahBn5k
         S18g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386316; x=1797991116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fsswcbwOJtwp9mY+tteeVS9oKp0UmcdzwvuNmImALhM=;
        b=cA87nTWL6zrefoHzz2FCgk3x3Iu8mjEsQn4+RbcOxREhGg6F6Oc7AFQABZwS0Q3lNU
         dRsGRPpAcRDapzrjxPCdYqFLMKScfSyHfcgAS9/KRSeZrJvb8JJ+4iRWPaIVeX7lrfBO
         AmFmwGc8iHwGhzzWJsLzt1s+a8Ev8na2AB9GGSSR5OueC1QQ/Piuu/b72rMdMEQy/J2r
         GCGTwRfElXtaisjHnMTCpdZXNwe6I8j9i49UsAQyUoUHt7lgO6lmOnMAG2zlA3qVsQVV
         5iL79uz07dwspPzuwOP05V2f43YMWi0aD9rySVKpWgTGebRkn5f2p4Dbjk4rEPL8uc0E
         cNGQ==
X-Forwarded-Encrypted: i=1; AL+hErG0Tb5YItkOm44Vk+Otww0rEtxgUh9YpLWIjqAzanvg9q3DaaJEFTcJGY835Mj6AGXtGU/HAEj/FA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFRRa9k2Z/nRvCbKapS9DotKw1F0ZaGiqKqUuu3uSvAm4lKG4Y
	EVqQl6AjO107MZHuhyOIyjf8DSghguN0yxPyS9ekhClzcEI9DMvt0xXg
X-Gm-Gg: AZFdTZdfy71RcNM91WLGWq891Oz6s7vT2m589zIInfKPwee1AdYDerG6p4Eh3eSOwMR
	ip3sYs0a8l1uL3hk0pjDr2CD8k4mrZ+Zs2WRDEasSbM5rC4IYASNYl4ruEsQS19kGbPTqQsc1Nf
	YPDWXfy7LR5SDuM4QMjBUKqXcz4x9dG/oJ1SqadLOG5FZK0jDoWU4i5SZ3rCKQnd+/IE0EGfx+c
	pGpkFmIvU/+qVZbecjjtDV6ey44LWvVQPChNd1z/gA2SwZMecow7VmGEvpECNV9E/fuAZM005bm
	Ii4XiqN+A4hiWe+gZiSKLhLTPFE9DApD+BrDH7lEu95rQ4XdMalwq83cr4olMRK25aQk3hqAk3Q
	74N7INH06SozvMUNF2zCb17YJNUgmF3WcR0QgiXO/UYhaTKHl3QgTE9UtSYHgloj5cb5AhRAXCV
	NvrA6Yk177yOQjJFPjpuvR+ZRZe26UaFy0cNYFhuPgmdzTC+QNlFF3ZQZeQoIwNn2apXJP7r47/
	HwzQrsWFycsfI2JDRcs36aWELl4ZvQdS47q1XcbLn0sWHxxbKLxFLqJuFoCrCr+Rir0GtvE+F5c
	41bkozy87yHmApaXt0dlk4Duv5E1C7xilcEg65j9qCAVROx0KJynRUgPJZfWaJqFkGehFzFiJIq
	9AZonbCYJBe8QF1t9NZfHLYjlBLvbhvVNz3yb1P6Yr4yMeGB05Uwa6mPlfq6abTIjJxIw+S+thr
	dft0y99Z+2n9yFYDitcC8cE8l8RcYpA5+CG3QA1Rq7w5Cq/NkaIwrzvyq8mfLUzR481bcIsGIEq
	13m6+exKhx4wj1nQOCGtlBiVD0xGVj8bIW4BCPjKnoxal6lTyd+nKaDpN4FEmOCJcSLGqprWM0H
	r+3wiFpKs+rB3/d9P6zFzw6hVvwGtHiZaah5JEo5Bg1YDNtidYmos0NaeFnaa9OmoG+1i1y73yU
	HpA==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr770244c88.1.1797386315560;
        Tue, 15 Dec 2026 17:58:35 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm7674226c88.14.2026.12.15.17.58.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 17:58:34 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH v2] io_uring/loop: add timeout support for BPF event loops
Date: Tue, 15 Dec 2026 17:58:33 -0800
Message-ID: <20261216015833.77831-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <54f0ba52-c044-4fdc-828e-e2b951a1323d@kernel.dk>
References: <20261215234658.46299-2-miolini@gmail.com> <54f0ba52-c044-4fdc-828e-e2b951a1323d@kernel.dk>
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

> Can you send a liburing test and man page update too?

Sent the liburing test patch (test/bpf_loop_timeout.c).

liburing/man/ doesn't have a man page for io_uring_bpf_ops /
iou_loop_params yet -- happy to add one if you'd like.

Thanks,
Artem
