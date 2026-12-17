Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529038;
	b=FrWiyr6QdvMumZL97oLvz76cEBQLc+Jag7rJXIIWApVTceyqrnsWH5Id1hoo3p1TXPwO
	 nsM1hnSg+ih3zUkzau8pZ0NkssKPgz5r05J7ax3qZedm4p5XLh7CJcbsiWr0nuLOGvhY5
	 2LPDXG1uWt1NL8qZCjUJjN7qsiKG5iYEg9MAUMCh5hFmoEaYeVG8iwr0T1M8X3YklMaRy
	 b9Osb1FhejmunMcGoPpS+83WRudOgRO4wHlOISUFr1kCoX3uRnspSuzBnTXKi15tfuwI4
	 Q6zP0urxaP6amc40RLsUUAundxXOmScokPG+dO98gdkPDkGdrRvoY1A8SiMnkIilqkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=t14j8WT4mroplpNP7yeXV0e//CkLqeX6eePNn7nlpYw=;
	b=dyvtuiiEigpI9XErXAUObt0N2CToZO3DzY/63ZA4JyguM3Q4kDBCZDkKWVAX33n/PawH
	 kx/d2QvlUbXgQOEoR7xayDHQiWiqaUmxDfix4AI+STMvzWfzwurAYiTz9TcnWjTQexakF
	 eWYr3wO5eqQUWRtYGFNsl66BrvNcBj/Dr1+4Kl8ar7Gy9zMvTm9Ihc3wKhmJ1K0+jBbdy
	 1rm3yy+1PxOVxLIbGh4k1kWEusxfd4Iu/bBsWuvYHCmW2cOJxkwIjEuVAkBc+TpFYifpo
	 +DJXrh7Ia3+uH3+B4CMCYn/yQmaI7YzumgwfTGmhEs+dHyUtQ3fNtDtyi6lNYmFITOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="kR/I4IkM";
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FD0606A68E
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 17:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FD0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kR/I4IkM
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4932b13c4ccso591783fac.3
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 09:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797529037; x=1798133837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t14j8WT4mroplpNP7yeXV0e//CkLqeX6eePNn7nlpYw=;
        b=kR/I4IkMyWwdkcuCrpjh8isJbVAXo42/gccJ0IthHZKTPgoMDo4Q9JlYpSMMlvnhDB
         AEbOHohOaGEdQPSoxmHw2uTrRuAwZNkCxLTkOEK7t2L2af3KILT1zvwC0qkUYXK5QlEP
         qM3axN+C5y+rQLTK1NISCLN70Vi0VF+75fa0GOWAguomTuC2Zuqc30aSTK/fus6kzz3A
         6apLdR4YrfR+vJQBad4zZxr6BWELH6kIdKr9OQ5Mmpnv3vR5/k+qAj6l2m7iq7mf3rkK
         zlxdcGkIf4E8CJf7BhTOXVMJUB4/Sn5CM30ssXQHk4/6otyW3LwJ9ztP680PvMU7G2MJ
         8Ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529037; x=1798133837;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t14j8WT4mroplpNP7yeXV0e//CkLqeX6eePNn7nlpYw=;
        b=G1D7eWkBS/6eIu82iTUmHKxVhwv8Z8vXhMIJc7cWMKHbAyil0LulHD9LTVFXMxUBqq
         cBHl2RTmAFGTaFczkTxMgldkZKTuBiwYNqASmobiSD5bKAK2wUgmdoqSLWCv7zOjKdwg
         TI2r+8mW/D1aDsICPy0ffd27ZxUCj+8bz+4qI6TJZTTkvdyYGwl9NMDYtlKNgliKJEDr
         2E4ufh/9PjzBcZF1iP5NkNiQX6BvzdZuFPtgIznavazEDJYA/oJxTEdybShANlg+cs0B
         T4QHMtFeJTk+wtqdQ1Tj/nfOmf9eL/GtTMjGNlSxwsD7XAGnuGzeCkEF2KGjRR0gua1I
         r14Q==
X-Gm-Message-State: AB4q+uErgYVMKW4BfQ+rNq3Rme20kxSnWtzIzmaLyiJ4Z6VLAlHyjeIQ
	fdR7a1A4KE1WfTs30rnWj/juQzd1V2uzpUEooaIBXusTLkFlczFSVKQ3KfwhmtIn//9LqM76MXe
	jnlaFAsE=
X-Gm-Gg: AZFdTZdrUBEOkOZUTIoX3Gf3nCD/Jmz0GX0eChwyo0wy6sopA6syVeR3QE2WkntZIci
	ySIPBYHtoJS7pRKH2YNOtuRxqdWNYNSryvqd5KFU84xbYqidNqMJF3Ka1fnSODBxC2eJ3bArAZx
	g73d/aCGg0+EMWLiVaq/N5HUwom7dH/zJvOoRXEpYCMGH4pjTG9StrPE0g+FzuTdleGXw3xsTH7
	hu1mecQZaVblcnXxVrQhnMy/e3wXm7oyen/1T8wDXmVgBJVIwKMLV78LhThKzlgGG4q5IPaNUwZ
	GelU4IkLfEjQNphgLej2RSRssU44WdKg+4MSXM4F0RmjJlCfv7JpYZYFJuBxBy2tP4nRWiQPXOm
	bXqBlEQ4VBXit0dzfVCvXa8rrvLMRXVEoYdjUiGD/OMfN3ICtTWGEIre+q9vngC6gvJqGqOJfCS
	VmC1KufMPu61WOCZmQW5zaOFfDWoqpXl1B0XEH6vsByJqEfEbu6PEJ0B4RvYOqkP7Be47M5ly5E
	TDqDGckySQf0+VNwErsrVAV1jwwRMZf96oWfb1tQwegYtRAKQ9zZrqza0tB62SS9i5+bGggxyJS
	bhNNdu4YVBEhcejwxVIB/mPUrUtzHR4ySpJCfIvwp2sPLxbvB/qq/wFPEI0r5AnEDTg5nWMG22j
	fSehAtFZ0HBx+qeVnpoTtciSz3k3Y8Su+nkUIfevhRWijq2fT05hILx8VyYHCf4WOkGJ8
X-Received: by 2002:a05:6870:b91:b0:447:1ceb:7cc6 with SMTP id 586e51a60fabf-50c8de33372mr1878308fac.15.1797529036995;
        Thu, 17 Dec 2026 09:37:16 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm8090334fac.6.2026.12.17.09.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:37:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io>
References: <20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io>
Subject: Re: [PATCH] io_uring/cancel: don't miss the last completion
Message-Id: <179752903610.1987321.585320897891605326.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:37:16 -0700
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

On Thu, 17 Dec 2026 16:54:49 +0000, Josef Bacik wrote:
> If threads that share an IOPOLL ring exit with I/O running, one of them can
> hang forever.
> 
> An exiting thread checks if it has any requests left, reads how many are in
> flight, and then sleeps until that number changes.  With IOPOLL another
> thread can complete its requests.  If that completes the last one right
> between the check and the read, the number is already the final one.  It
> never changes again, so nobody wakes the thread up.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/cancel: don't miss the last completion
      commit: 6a4bd313743bea55b703539123031f4f16b184aa

Best regards,
-- 
Jens Axboe



