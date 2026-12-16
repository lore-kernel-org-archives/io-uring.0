Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401523;
	b=QvUCFJJ675IrNJBYIRgyEsFjYhQk73twGsj2V8Xie5xZpzgj5WiQ8e5+peZ14rydSRLx
	 4rR3KKQMSh1lCvuFp47JdC+tmIA//PWGnzuq9FRRP65WEh6rUJDAuEaZee8NJrCIBodV7
	 aQeQPQBazOXinCV2qs1bkzFtgtdqlAEQ38IZnmzoxv6aqT+tzAwtpVpPWfsAIm+41eHFY
	 MTrt1BoXx6+waIHqfid0k0Ax6Y/31qgEb42VsSy6F9SMbpaPFVRQNi3oDMsos0VUHEurt
	 l+aZPgUY4wDWG6alswUVTXYc/y7noRgXw0KH0nIh5Vn/wQMr7NaTjZOSxcv3by7p02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
	b=XAsMKvlYbtDYCaqnwh5cGgjNVEePWFK2ZAKumvYmHdqdalczW+DGx9ewhFwpZuI15cGu
	 nDCs9DAgjyHeAvj9zawuplMN/nbZTvXhHIc0vLcDIOFagXz5IhU630TmE1KnL1/Pu9dlF
	 qw1gl8sp38KihkFCQ8YIhaGIPw41zH/eaMaZG/5k1BBt/l7GzRcTkM8Q+BzYqwyKfgbGx
	 3ieun2gUU4TsSiw1bbmX7diDRdFTOlxOW7URdXEo6xccrmdFoxf+XO06BbK10Bgxp3VyA
	 +MDKa/qHp7XPX4td4m/lge10MKcI5LP4Uidyq9Z6VNVMPlRrrBKiEmFcWstyz8sNiTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATsUTErC;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724D1606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 06:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATsUTErC
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b5e3f5d364so140033c88.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 22:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401522; x=1798006322; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
        b=ATsUTErCM8s84WKaiV7vbnTc/Fb7GtIBwqxTYa9Kd7kCxkQfBvSx/a55thCR6MH7hJ
         u2PjJtjeLOvttOo/ADEybCKAr6r9Zk7zcnY1R8umZeaESHEIA28A3LEVXI16Q7ii3rZj
         L7rtJH4W7MDzglz/Mcb7RQHsDoWmphfDEDnQWwC858k+M+ROCcOL2RpIdCLP2jtaLp8z
         YWP1AEdenJMNf4jn0RyjeGJ8/rqrvTbLxkG9ml2eGObkNacm+9DOe4Oq9diDEmCG04k8
         GN+Xn8aXg6MB7tM1sCwXnoCKPEEN894NYPXtF3FQsL6tZ4Jn41ONbhfHv67cyrgoxHK0
         I8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401522; x=1798006322;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
        b=k/MQYtD8D1l8Uq9KVsYSJ+xJ+Ov0530FoX7E2925LKkDew2F1IZfY6Ods/AWxMfp3b
         dB+GwL1appt3q8fd6RfBihd4ILgaQaAeGE2sQuWbDdSYxTq0yb2I5RdFn2A7+jjF5VfH
         0HOQXDmfYbY5JrcAb4F7UzCfnlP1DN7gTlJN2q8jA2m5zD4gZ9+erqZBPrkqWXqAMnPM
         MAwgi6ETv/Sbj/rUK1bgBTYeM/B6kE/SkM2csE78EsVELPfZD6LVyahEUqDMVa0XVuWg
         tVmIbRtXc1tW78ox70H7wbA+dekguUec0z0FlD3QicxjeAslggELhYmeOP+4UbVmnQgN
         tYTA==
X-Forwarded-Encrypted: i=1; AL+hErE5a6ziwVMqz3aMXBxsL8Wyj5VPypY35bkvvBJ/RKg25FAR88Wj1AbKq21qCNMiUhsJcU8yGJWPEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGD7hrHQbLOlOoi20kZflAahXx7nIrUQChi3dpLAXtxO19z2OSn
	yWTGwb1YUk13fsqH3MxTaJbrbFh7ocYW7dZiOI2iywszJlT7L3WbeHg9
X-Gm-Gg: AZFdTZeJCP5fKCKemp87mnbhNIkFjmdaU23wMz+fUijWmkDWUq2dkUV3iwXQmUHLLc+
	MlYvSP+DmgFEV/a5SOmknNXRz/Zaqv31UV7xg77/172VYhWcl3c6FxwtWJIRD366OlhiWq4L7Jo
	z70ZFoLTfkMdf9vGs/UuSz2W1ItFMvjKv6u+lP+RLorHgltoH5RQypupG/YBRDWBXAOY07durwf
	ImsvOANAVRDDWg/0mF8j+Pp3OR6mwxCaBMsK9ftpxOjrO7qANa3/NKvO7f10rA/hzwjB1QdkqC6
	goSEhDi7CBsWgLo5AStWVO9DYblQ1C9gG8kDuMUBN87qnqgJcWfXZpmjn52KGfCyRvbxf+GNvMg
	dVrTr2Zd/C/8AWMtwZT5+F8MFEXx4Zb3LV580OUpqNBcyOwxkhTrnZAaI7gX742IKjSM2zksoCg
	bqLvHcvml+svpat/oHAMi9wCTgtKnsqdiunNmgPka7Vi4l7WVUjCURtJgwo2YwF4Y8CeYfrYf2r
	Cx4e20x8BVnktXp8DrFp8mvKEzu0AxRDh2Frp0L4NjKNewwSu+g8j2i/VXVR4LbDP/3+tdkO62v
	A3uyFkr00N/m/Chohi7sd/7x33fY2IO9Cds2SfwTZ14q/wzFMxX47dHckgPF+Qwik60J4akFnN/
	cytcE0+6KOg==
X-Received: by 2002:a05:7300:30c8:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a5744ff0fmr1535595eec.4.1797401522451;
        Tue, 15 Dec 2026 22:12:02 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30316sm10141116eec.16.2026.12.15.22.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:01 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
Subject:
 Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG destination
Date: Tue, 15 Dec 2026 22:11:42 -0800
Message-ID: <179740150271.711611.3743195024614287192@gmail.com>
In-Reply-To: <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
 <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jens,

Thanks for your review and corrections. I will carefully go through an
updated version of the patches and run thorough testing and validation.
I will send v2 once it is ready.

Thanks,
Zixin
