Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600116;
	b=lJBBMwYHN1JSAvVkoyQKFID4NLURvUhkFwiQ2jz6/z2vhlz9XuTUh7Y88fezy6XP5Rjb
	 wZXn4VymZdigBlPhbwO/IbUKHCS6B2TItT9AIbOwr1yP23ajl6rfCQltnvGdPIE8SaMJm
	 fO8mMCQrrmzSCe6MoKaqeadc1aZr40LmOplMVCx+hJAtn/U5qljRbQKnD5IWDKkp0aT0E
	 boAph4rSzakYsEIxXrqg63MfIB4fqi+53RN+ftwhUmhWNtHYLOBQmPtrdWxPECeNDWCgw
	 sBP+EVCLcc+x7SxgizS+YKQejHmJZ8QM+cZP8Ea6vujoqJKrlilk3yXGkiaAA7e+NsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Xmdi2AApKBDA49uYVuE0kSqtB/mDK5PyUl99OYJUyYQ=;
	b=h5836UG17sfHZ/dHyMoLP5SwS+pjoH2XGhjFYb1UVYnDluVjj0rvZ7LHxapUMUQeIMI6
	 dzCEVwDLEOOl/guIDeFsi90w4+H0vVALKda6Jpv77Vxbmo0vRKyYBagzfmmamfgHSsnDi
	 JHH7dSTF3lOFg3CwhD2mEOUwZ1V33BPSRlihAX4u2wGAykMlejPR5t2jsclFaz1Kgf0Au
	 qpVjKycYaWObXUcAFhe+AwiRkqNxEcYdTYoHDSrvdyV+bBuGv9J83QGOU3r/hn7uhfBAQ
	 nJ8PpvY5CLbUgLfZMp+ZjCQf13ZYlNjmNZYelqkC9g3K32wfF0RbjT+yucyoeQPaYig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="MWzBAU/o";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE54606A336
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE54606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MWzBAU/o
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so2381882c88.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 05:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797600115; x=1798204915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xmdi2AApKBDA49uYVuE0kSqtB/mDK5PyUl99OYJUyYQ=;
        b=MWzBAU/o4/icLb+ZZK7Gc60itAf62vHBxHgNwYHGWqgRFe7Duw22d7lBPwGjVtj2/o
         4ptwHJ1xrv2c3CTzVZn1SfyZRk/GkTFVJ84XvopGRnKDEe5xIJKbpAnfAiA8ic88rskT
         /zMU6kEeYblpEScCQ9JcnxaavQvwlVktBs+1ISMhkM+Q8/tNIeQboKfefsR1ASiSBwMI
         /0V6vXbnrGQILyuti0NwYsPZ8dyv3sxeHEpnHBp2KE1SEE+CID5pGRxkHCEwVtB906y9
         c/ffeX4rdP8EYvLsDYtvUfSIqBgbe6rPqjgCSxqoNqINwOCpIR0g0TI7poDouCD4csoS
         BwTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600115; x=1798204915;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xmdi2AApKBDA49uYVuE0kSqtB/mDK5PyUl99OYJUyYQ=;
        b=XP4zaoeLGOeCof8aWx4qbikXXPqXD0vnatH4Lywn6Fa3cs20/S8H++ZK4zeaMjbpy5
         jYlRKFHqv4Kwk8mj/QzWjUJf8pWZ51Rtvl0NNsjxn+qpoZ6pZAG2TS8TPPXQgWafGqOA
         n1DiZ+zcfr0EegbwV7dBBIzS8djvp4cIn6TTKBtGMXEIXtMubj+O5LQhGipoip2iJl2v
         h/Ip9ZMGbJlYd6RqzSOtAu70XEjKMMWK9wiuseJj+MppwFM+BZaOJkuG1NMuiivvPGyY
         pNsT5CYpFCec/8zjp6Z3AYqHb5P00N2ugq78rQNzADUQa/gDdHM2/0jmzmgkvjMU1d7V
         dIew==
X-Gm-Message-State: AB4q+uEZOJPGJowWnH2yQcZVHU4uaRI4A+LQG8a4+hwnYdN4nRgd14nn
	osTB2b2+KEXqz4A/srPWLsL8gE5sbapNUhX+1UaxupvS4Vyxsnxkro82EJ7Y0eIWM1g=
X-Gm-Gg: AZFdTZeVe6dxxyCnWCPYhghWNr6UyWOd9NISyldbOSe82oKRuKNOliBnOsOcqHIWLvB
	l6enxrCvmAWV1IrcGeikqR28YdBOzVHF9hGj5tlHrkBYPNl364nqcay19ES9gGAzxVDh0pOKnM/
	o33lb53B6TtdQaVS6lI806lteQocgCMlTuNOZxLnySi4BuHqsQEsnDkksyJczRwFnfvMTJsfIdI
	CatlSUWgASaKTAfj6k5fG9/L+0fR6R3Hz+JPqOyOrRlsRvt1HDyEXJiEhfNsJ02uyyX9qNuebgv
	TArx+jAul9w9mWutvPEgHuDQ5ndfTV/cXsAEXwDKGQXN91jysWAuyNKR59KKSEIT1gNoryU+xP0
	dZUoQCqeXQ2OauQxmLrRCzqbgo1JrsHn4Xbz2l3q+jlvOoT6FLcD0WXAojmChEsHIMWF8YwV3GW
	EpmPDdC4oB1ybNGvLjtgRVJsZh7YbXU6KuNOtTf9CU+y3948hltqsTWBWTwp/HG/AlBXCLq0u/e
	0uFmerwnAmdMEO/lfCPEul/jAd8TUJhZ7l3yZzoikE+o589A0pUCwdfn7+9OcxBKbr3K3C5+C/y
	DvGfrf/Bh3jW/niB+MJezgMPupjosr3bkn4s8dz2HjBtkKDzgm6hmlTV2HYazUV4xooL0zvsxQy
	jTBXdRP+vqe/sJroAPX6VuDJZ8ezYXjUIqTk2M+8dNp68GK0mWLTK7gLE4e4vcizzbuusXBJcA/
	uO2GeDmAbqxpIJpPhN
X-Received: by 2002:a05:7300:8191:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38a72681dbemr6797531eec.32.1797600114847;
        Fri, 18 Dec 2026 05:21:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm28506037eec.5.2026.12.18.05.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Samridh <samridh@modal.com>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>, 
 Gabriel Krisman Bertazi <krisman@suse.de>, 
 Stefan Metzmacher <metze@samba.org>, stable@vger.kernel.org
In-Reply-To: <20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com>
References: <20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com>
Subject: Re: [PATCH v2] io_uring/net: don't retry MSG_WAITALL receives on
 SOCK_SEQPACKET
Message-Id: <179760011393.623766.15526147910589860846.b4-ty@b4>
Date: Fri, 18 Dec 2026 06:21:53 -0700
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

On Thu, 17 Dec 2026 23:37:05 -0500, Samridh wrote:
> io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
> receive on SOCK_SEQPACKET as well as SOCK_STREAM. On a SOCK_SEQPACKET
> socket with records a short receive is a whole record, and recvmsg(2)
> returns it even with MSG_WAITALL. The retry appends the next record to
> the buffer instead.
> 
> With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
> socket and a 120 byte buffer, recvmsg(2) returns 50, while
> IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
> record. If the second record is 70 bytes it fills the buffer, and a
> linked request runs although a short MSG_WAITALL receive fails links.
> With one record queued, the request waits for another record or EOF.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
      commit: 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c

Best regards,
-- 
Jens Axboe



