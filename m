Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479476;
	b=PSb06wcxoaRuA/cdT9cId78E1rT/buqJ6S6egrc8ME+MTT55DPo+uEdZ+rrrTYGxP3A7
	 rbuBfyHEjo1F5ESgxPytitmrP294pKOhMhdmJ8usLPOtImXGLc4Z7BJ8MjKepaUcjp0HX
	 PL4s3/YB8Oc8wmA2Fcb1bOfLMW42ieTs9aF6Uv7yuu8zGCLZlq8IZgkUCdehvKgpMTH7s
	 lF6DQAJ7qDs5DQkTPTB0/J3Q3SOqiXHVrmgMkuMLHeGB8iMWH33A0689uaDohbV7aSvju
	 5+CszoLgVeZxSD14E5xpzXW65ZFMfKdOsc8TV2qQJAv6if+nVY9qwl7NaBi7vpLbQYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
	b=W2sOXjXH6liZ74yVHsfVF/PSYijJ0rL7mPTj9upVPaj1iNfvyD00Odr13HL5BQeixxFm
	 1CB+6brQhlfWOjVlD/y5zAVdBIXt/IubQsqJYed/wJ5WFzfGvU0rrw+ejR8/VhyiNqZ6V
	 QkCKB8FKfY4swRjIUY/wf+54MbdWStrjPr/H/nG6oFpuJH6JxuKZxpvjxU/oiczEctZtr
	 Q4zYoltXs5vr1+5re6IQUVmGUdU1Vw6dIWnEJI+F9x+ApWkY/vLHf2g9CLy+WPoW9iHHW
	 vTpzWdLyn5KUiOdKZXrO50lKPHSk2FLgLjj+Xqwc0XdpLj8yCQ54yLJNj1itba7tqjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhL1GBWl;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C1B606A32F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhL1GBWl
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf7625cso2349150eec.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479475; x=1797084275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
        b=jhL1GBWlG6x/SHPKgIrOZ61ALY7QuUVxqsA6mdRyvxyDNabjMAPJI7Q/Ofj9Aj9K+U
         OEZ/+k4CNSCP0J/zje1P72ke14r/EcBe6QBDj/w+TEImLyr1YlhqpFqZcuI5d7R61ng8
         OpiXXUV2r5T3FM+kYUWLargjGbvpGJP+TqqvxqaPpP/ypqoZ6AAgJbDpGEJWTIoYEAzx
         +yPzHkb6OUniw1ve5iZ4hrIva1X2lLDUPqpKPfptQR9pz1LhgJVsTkwa/QhL9eE8K4Uk
         KNADRevWG2jAIpwXjLkUarQMmvi8P3nxCifUS1tHxJ2xTbAAMg3AC+qhJNnnqBm6TM5U
         VRaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479475; x=1797084275;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
        b=hLCOdOx+6OtszzKyTFFH3cOP7x/ub+zCqmRvL1q8yT+a6B5IxS3DThj3mobCwsKCyp
         2xFIC1ywz5SDfjVtLFCu4asQoZOq60/6U1Rcn9BSWkH6u3OY9i46+K76PZ3sESYFZ+BJ
         rP+k5V6qhESqiLlYX9KNPLc+uj7j5GwbIizEv8EiaID0Ne931Qh1kWoa1BCd5cYM2Ccf
         qslIGrgH1GedbnxJS577h18q1VS3oMSFlkZEVIH0ds0d8LLy8bBcbAhT0szfx7Vug8xx
         7js/9MIV4BrE/vJ4D3C9OpgKUpQIWyVdW2pWECUgxG1SrteBHn+c+/2IcTqwC2/ubI9j
         NyKw==
X-Forwarded-Encrypted: i=1; AL+hErGCyZ8bcjKZl9Ed3CIUFa1ph32ZyLvrQD8fUESsgpCj/AmLIfTWUuZEw9uTsosrpBbU/xnXYv+cdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcTDKG731Zff5agg6HzB8gZ6cu46oGVjH9AcazkqUbjmYt9OpX
	GLMKzeZv5kF7uyECPYjL2iPjWJZbMmWovMNUF/RwTS1ud/NKZ9Kk0OeGNvhiWvBk4Ws=
X-Gm-Gg: AZFdTZd8BcbM44T1jlfKHeSBpFiR8MsWkGaSE6rF1pBQpfgJWLr8o8zqtmwq9uHNLxq
	FjGOxbY9LlabUyjk5/MoMEmNh2YMMkGsL292zlNIgUFzZTWiIYbnn9lOpcLDnbQZem4fwmDpnno
	x/iiHD4liYw7PAoZHnS0Kmb/ed7nx1iWeFLQyfDlHnumbS1am30sYVqbMQkfPryZiqiAC9quLhf
	GRA2BE6wRcXCe9zNrAQyaaigPdhVm9XtjMPEsBOSPDEVSogxlRxErO2BkGASn04rNMgMApwPHE3
	u0AMBjG3h4z+BBC7Bq0txEgStCf0sKHiGtuH8zztQ+lm4X+nnxHG7d0D1i53VgF6m6fqmDeNaSt
	42Pqk9nMn2wZUY53/iA0iUdWq7iOEFSoabypjEeov6aQKDTuhV4UPkJP2MASAhggeJjFY5LVHb1
	6Uv4Pf3hOO0VRsCpWWUrjLFjuScIW15L0ePbZfbKNbluOhZePCeMueUZZGyVak82jcBjli+kcKV
	0J3ozlhw0GTS3wUHOr1opE/SS0LqvwKKuw3T6LOhSG8PqsXIQw9DncgrAZ083AJfPcKYzbFg/vt
	xQIVkcLZxIiNG8Q1OE7ucFdEh2y6N6oAf11qxZKx9G1wEEsXaDztgSFwVD/Z39puUUml5blD/rV
	sBMoup8NkN+fsAEQ0sWj912z7dSkUzTPM8/F/7yLG5HghYnv4
X-Received: by 2002:a05:693c:62dc:b0:386:c960:278 with SMTP id 5a478bee46e88-38752154359mr5232182eec.17.1796479474686;
        Sat, 05 Dec 2026 06:04:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27548551eec.7.2026.12.05.06.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:04:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Mikhail Malyshev <mike.malyshev@gmail.com>, 
 Felix Moessbauer <felix.moessbauer@siemens.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
References: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/io-wq: don't change the io-wq CPU mask on CPU
 hotplug
Message-Id: <179647947389.12625.12311286934873329999.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:04:33 -0700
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


On Sat, 05 Dec 2026 10:49:26 +0000, Hang Zhengyang wrote:
> The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
> online and clear it when it goes offline, if the io-wq has a worker at
> that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
> cpuset to new workers"), that mask is the affinity registered with
> IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
> the affinity:
> 
> [...]

Applied, thanks!

[1/1] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
      commit: 9eabb686b85ee4e59b988fa8a593e102e2cd2547

Best regards,
-- 
Jens Axboe



