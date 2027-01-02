Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908742;
	b=CUdBBx02h+lCvZID45DUEo27orgB6BpkzDcvibsuV6BEDWw8dv4DH64UOhgoSCiCIziS
	 /MF96p//dmWGW7wHcdlrtTxpRjJlZd7L+y7cTB6HiDrNe5rgCFg9LKq0cemLGql78/IqG
	 bNvVaYPEdYvqZ532z3fYDXI9fflZ/aNeI0Sl6yc1u2HCDaVV5g/bHcthIf4JaLnn+jfl2
	 m9xvTkjEILEp1nL9KEgUbfZxhMyuH29I++JMFdHI4FBOI9s5fhE3F8d48JHB4rmQTdmxt
	 5LheiPPbPe3M968a6gsLD8Z4IERoa1kfrZcTXQPE+t+YpHMURnre831BwngSpZTEjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=mrGVlJPw2Z14xtvNOO2NO13MQv0V3jiWPgDSyqctptg=;
	b=Ed07AF/HriNXokpqbyJFFeIdAe5BkUlwj4BdSZb9sIv7KMej6W5+QFihAaDmqxCt4LsM
	 AqZ9kXLgotL0O+gWczTm+Y04Z/Xs6Vme9nOLJT4mHK0lqHMx31phvwxbtAWDHpv3YzWyu
	 AIx0mqUJlPl0TovcrEnww49bAJN3p0gOZhhkbv1mNEUb/P+siarBEEPUwJJWeecJkzDmn
	 zlQwnV1yNmE0CEqYr1sfuzBjBXJoIEALR6ct4ZTHBu/y1Mh8K84FRUFqiHV9up+nl3E4Q
	 AoDH0hswKbo/GeRbvjxWwsszAxrbkZL4/GzB5XNuAr1UCo+Hq0CL/U+8X3z56ayWduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ky0boYOe;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C21C606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 16:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C21C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ky0boYOe
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so6848669c88.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 08:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798908740; x=1799513540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrGVlJPw2Z14xtvNOO2NO13MQv0V3jiWPgDSyqctptg=;
        b=Ky0boYOeW51k6JsHirMVarjnvNjY2xCSfVZkBnDCpCtRPP5Bg0G9AKt6nDYbWJotT/
         UR96U0imbcVbrru5RZTG93mBJfoSWleYOdoEC9Pg1yKSzWtRujIRr5/TGRLLDOaC+Bfc
         tv0Lq3h5l4w0nAeO0U9EM+giCicj2SN5Sz/8nOVFdvhyQAdEra8tXG2RL/wrFd4yEKld
         sMWETZqoKswSPiIgtgqcJm3y+iJ5/qz7jhe6ZVCjKc0yWDWl5NDuldtRR2bb9aJaD7Cx
         VmLxIg3FAht1CuooJUz38pctgIxeJF8PCzXIUQXFz9x1gE7oTr4KTSlVvRgyzsfs7TTo
         fITw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908740; x=1799513540;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrGVlJPw2Z14xtvNOO2NO13MQv0V3jiWPgDSyqctptg=;
        b=mVLUIB40lYzM27xAXTiBDayG8FK8HzfASp+V0kBvh/8Mz9fYfYduUIGXmYqtK1d8PO
         jWGN5+/6IIa4LqCs1i7TztqfALfRQwfUxy+Up9HhxwzIlPFBjvxaB8Lx075hb6HaU0og
         ZMjDKRLtl+NdE20PwNSVq7p1aVAEaKbrtvRdZhaxGAx9aiWL562yXFVOWRyi+ai8O9fv
         pnxX08R9/TJ2nOkHw+7gzY/MkkbGuXy5f9zOmYl3PWBwkgtWGPSZ/l9gVM0F7D0ZEejO
         FJfP+1aOP7ho0IDShEgSpMx74EZWOfFHFi8aCeFGv+rwa4ZE62xZyCvi5A/sGd7FK4Fc
         hxCA==
X-Gm-Message-State: AB4q+uH8RqdCG2M0DEmC69C1B3VpoOm2NNfsJxeaOT48Cmfnx6TxEnGg
	zNlJ+QX5zaOKQ8e/z3G2Be9R5rmCvNFfdGln1DkB7HBeAUGg8dv59UkF4PHOjUMV5G8=
X-Gm-Gg: AZFdTZdI/erhSdbEELY9Y92fIFDdrnQvVyYYgnOR+oJXVynNgNvWPUkUfGFo0hN9Wd0
	irduLEpGVAIVqRFZlYnrpzT8wyUY9Om8SzVhMXtyDGfUyzgVTkq9CB6RL2b5Jd3A50wzw8SfEMj
	PvJczFr6GUnUgqKZTI/PTg17UYOrTYEVXMHoi0SdU7FTilPld8KWjg4aUIVgoqNsXOr9hSc5bo8
	MffvdtzM5c/G89IL42hdz8VPQ202vBwD9gVkhvhM8quo4SUqbBcC6A6j9Conn9XNyjJIzPItwa5
	VteTBy+7cpWJ004n1SDaBrkGSdh9IasgFtotk/Yc55v78mQX4znxTr1amuWYJTVmElHrOXYMwJC
	6tlHM4C534A1Bgvks11j8yg+LZSH87JnxR6fqFgNVaeOti//GzS6v9xWQW/50HTC8/VY+ibsBK4
	XT4PqsZFijCSmHYuImCHv9hlKhkzB098Tdm3s7mEo2FmX3rCxqgSJpT+ulnEYvjfIoXoQhGHuL5
	g+BlQzLgiiEXUQ+7OKFG5lcbjMpZYj40wYy+UeQ00Zy7ssfFj5ZnuDyTPp7k2zJeVJJo2F6kA7g
	nHTL/D5UK8s7wJ/ZGwgOMgoGD2Cy3vADRYsSKABL62rqzMJ+SQhGgWXCY6FNwglXt+wI+9qNGIK
	moQvc1BSjg5FcbB29dpyFzJNRvhlhyhQJPAfeet97dLgMKqzkdyHJjBVgq5eE2H+ChVrRBnin
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c9b96c9116mr33039825c88.28.1798908739869;
        Sat, 02 Jan 2027 08:52:19 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm123348646c88.9.2027.01.02.08.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:52:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Adethya Srinivasan <adet383@gmail.com>
Cc: io-uring@vger.kernel.org, Yang Xiuwei <yangxiuwei@kylinos.cn>
In-Reply-To: <20270102104035.092533f4d23b-1-adet383@gmail.com>
References: <20270102104035.092533f4d23b-1-adet383@gmail.com>
Subject: Re: [PATCH] io_uring/rw: don't fail a resumed IOPOLL request that
 completes in full
Message-Id: <179890873884.645641.920286234896195332.b4-ty@b4>
Date: Sat, 02 Jan 2027 09:52:18 -0700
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

On Sat, 02 Jan 2027 10:41:01 +0000, Adethya Srinivasan wrote:
> io_complete_rw_iopoll() compares the result of the whole request, which
> is res plus io->bytes_done, with req->cqe.res, which holds only the
> length of the last issue. The two differ for a request that was resumed
> after a partial transfer and then transferred all of the rest.
> 
> Since commit 4d3db66c5363 ("io_uring/rw: fail soft links on IOPOLL short
> or error IO") such a difference calls req_set_fail(). The CQE reports the
> full length, but requests linked with IOSQE_IO_LINK are cancelled with
> -ECANCELED. Before that commit the difference only caused the total to be
> stored in cqe.res.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/rw: don't fail a resumed IOPOLL request that completes in full
      commit: d380d9552e64d8f8178fe4fb285d33614a360da2

Best regards,
-- 
Jens Axboe



