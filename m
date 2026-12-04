Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411964;
	b=TQrDmq85KZ/gJG5Zr9ai8JoCyhNeA3h/4jPQbjiaebE3vzy6A+BD46vquOKK/6/uT8cW
	 ntg/5yEQZzdzyk+IORXa3zbyMsxdXM0cAzImPQkW1npdSu/Pi0LzZuO0bXrkIvVq3rWF4
	 sZkkUaARZxEAkwltSkAROVrZgauLINxvQLxUtHMNEGqxnvNOtxQoKxgyG5+woe1eTaRGq
	 MscekVBUxYz1JTgVM/mxet0ujo+TN2+gdz9XXOl2Ims0GONXgii4iQWwrQQhmeph4YrSd
	 SIlq9rFEiPuofzab/VQv/c8weQHUgvsY9zHgBUgYov8byGLBcCpf+bZC9f33z+XFczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gjYTCoJFlWeLOrZ+x4D5ETMOBFtzFAc+SGc/1ItauJ8=;
	b=LyzqjTnM+m90rBkhz9TKB3kyizL3QGfPCqITJouNnVGDWwBRypPQgHR9VY0z3tnKaZ0e
	 4RZaNLEqad/o4a3NNIat4STulhySiiR5w/lkVKLiDl8EqsnUDG6GWWZs6Cc+mQ27WTtMJ
	 Ke2pMTznaz1pMluqYyDgBz4PeSiib/CU1xeNC+0mUrvd4+MqkyuzBzb4AIDfMHAOyH6WI
	 x16gYgfx56EP4AI8lMTvNshKGdWrwheB3nTtSMjxlqcNzzz4KrR2Wg127UFEBgmXeQakn
	 gM3zOet0iLgX6nbxnMpvgYgDRyhq3QUfSTFNq2wYK8dNEOFjbWjVB6JJDBuqNP0gT8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gM0tnaZf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD4D606A32C
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 19:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD4D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gM0tnaZf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso1684398eec.1
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 11:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796411963; x=1797016763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjYTCoJFlWeLOrZ+x4D5ETMOBFtzFAc+SGc/1ItauJ8=;
        b=gM0tnaZfIQl/HpvWRBv+gIHpfHo5cyIRxLIdsPNzWB8YtTFcpkbVC8KCXFdqEnbwry
         hkOa0V5R9WXbxwsj2hEQCUtL/ZWNA3c39t/d6D0wXx5yqwsrzthP5QRJtwp5vLkET/tL
         EzMLYWqs23nJRdYPBNfes8mJu/cu7zZgjm6Z15kgO2PKh1huBEs1K9x6/+Rxg4c3M5/S
         ews91dm79iWfuA2vi7hGaPN7iYwC8GDrx1ue8QcwRSJ7xc6wAKNuiw6DGuwrG+wu7WM0
         Qg2Jn97xDXnr7aFSPNfu9iFvpdDXk2o4cwqCMN85V4U8yjjncKUlHqb84V6vfFzLyQCh
         RJ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411963; x=1797016763;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjYTCoJFlWeLOrZ+x4D5ETMOBFtzFAc+SGc/1ItauJ8=;
        b=IiVFdBTchQymKIlOr+J0yQMypki6iXdvDTrg+4JAn3nrTwitTUVXEoqyyBMI7m4rms
         Ws6Qak5dCnVJVAoBKoYAK/BFrBXv1y7lxiDZaX20hwSZdwgQ1hPeFujrW8wowmSSWcdX
         wDmzaZcgnilCkWDjxitEwavjw+++igEtwP6cYAKS/L7R8QeM+jwLec6eABnxfR7+dSdq
         3jC9fYEUQnWB9KKk3UfOtNLfgShbTF/CzaaHAMLO+7NjKIT7GZczrA4bqMZVUGJ0vNUo
         0+Ob944hIxzZnwuEFZkH2IUpo1RJUFZ4/Pe9EFqZpBAM5WCh7d6l79Vcm/yrBMwrDY0R
         klPQ==
X-Forwarded-Encrypted: i=1; AL+hErF9y3ICB/gDXGVErmw51TunLYDRkuQ92wTFEDxSiPgV2r+RyBx3dzmoYXFQ1m0K7pNhKjDJ7Rw6aw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCyuCLAwua38U8p6/8RWNNNuk0rIV048GQsYjh7yH8rqNjxSff
	Itabz/aZcmdKLWWpInuqsSr3y6fhxSQdqXuln0acEpQ1XDxJJH6QJ76zIJ0DQCoBqek=
X-Gm-Gg: AZFdTZf501jC35GPftUmPnhdkr0T/uv/b+41sFhbQ3vKS6anTkXLH2FbiWj6ne0Sd7q
	rJ1nmo2oERqpoVfaR9DEklkLbZYLCwTF6W0+0ihI3GRLJc99XDbajgLrvVTm662LBlD4LIWzgOi
	35ELwcqQeEttUM+WU1IGFJiaADkx60vAnMczu+pu8qeJq1b1PBA59P2kPMAPfGZm4P25NfcV+ks
	dbd/66sD7zIbk65PFhqkDa6mSmxNALNLfSLF7v1noEI1WJ4GkeybbBkS+Urq6DX7fZtSfxUVr86
	40Xz4aUzZSD7pOvvZidf1GK4BgqmUB5Ls3RoIuof6ovoHwscfjfB6xM4jNp9NCfSTatN/nRiiZ0
	yqG5qmRMIxDrt0d6zUHhCsnYk+tKvMxbbHJpZu8E5fl/2rF7RHUtESfSfDe5wVucDlGc0VXb24V
	FE/WjOs0jswz63gqhV4FEh4jC+0AJAvT2yazyKcKDpcnSXtCaoIQAxqBqkG7mn9KiiymwO7pVtv
	rBUf6dMas8pKbjxA//Hb9VkDRKiqkZIr/4IiqdcE+L7voTWAsXauCiVGZNgrIJdVroB9POUACoB
	Vu/BdDwjCqeKHnqIOikmI3zrsCbPiu9aUJqRYE2Ze4jPDFOUf+0c9VOPxdbdZQD19B/7+Z7L4y1
	H+3s5NyjAbe8dmcVhCp4EnnBNdNFXaRa6PfyYP6Ydr5C+Vxfh
X-Received: by 2002:a05:7300:3f1a:b0:386:c6dd:261e with SMTP id 5a478bee46e88-3875211d653mr2795012eec.19.1796411962632;
        Fri, 04 Dec 2026 11:19:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10917097eec.19.2026.12.04.11.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:19:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, 
 Caleb Sander Mateos <csander@purestorage.com>, io-uring@vger.kernel.org
In-Reply-To: <20261204174710.131485-1-parri.andrea@gmail.com>
References: <20261204174710.131485-1-parri.andrea@gmail.com>
Subject: Re: [PATCH] io_uring: close poll activation race when enabling
 rings
Message-Id: <179641196188.96022.5648021473177594169.b4-ty@b4>
Date: Fri, 04 Dec 2026 12:19:21 -0700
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


On Fri, 04 Dec 2026 18:47:09 +0100, Andrea Parri wrote:
> An epoll waiter can hang with completions pending when polling a
> disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:
> 
>         CPU0                            CPU1
>         ----                            ----
>         io_activate_pollwq()
>           submitter_task == NULL
>                                         submitter_task = current
>                                         wq_has_sleeper() == false
>         poll_wait()
> 
> [...]

Applied, thanks!

[1/1] io_uring: close poll activation race when enabling rings
      commit: e20a070b2a2ba35411251850c8969c1ac1838433

Best regards,
-- 
Jens Axboe



