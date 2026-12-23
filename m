Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044382;
	b=WvTmFxRoIDA97O1iXdlKOBZs4aT9kYVHYvivPDmg9QOGFlOr7nJw+lL2/04z2BoP/r9+
	 JJSJeAbRJMkjZKsFhPPDsNvUwRbYie5REINzofXMRkFzUWYUSfKHmadTvOE7sEfzZJOQ9
	 AQGQLnkWOkh09t2cgjgji3wJc33DhUrVe0nDbIkw1JE/THgc/kMMhB1rlPmRr6nSVd3Iw
	 nKeyOQ6YT7S87BbTG8PV09xruEBG5yYXpW68N3NdV/ONw8PKTyC5nsvRteaqAH/OYEptG
	 OQRniMOE5cOlj8yMnSfJvlndFwesufZjPbxKfxU/DKCWuCtTEaXP9xQyrxsuRnsSM1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=vzk8/pL0Fdfryb4zn3Xk3UNdPgk83uLWmKcCFWwQ7aw=;
	b=k5xmG2yWc8dn6yEkue3Gq/XGrNsCUqCWMHJzGdBdRD/uPJXq8BKw9lh9cccDaLg6Lnl8
	 dOIBCDLSEE/SOdMt6b5NAhhE/Gw6MLzXmTU2LV3dY6OEm7rylyzT9GH/j4L+O9m4OuPPg
	 Qux8mGmrDrDyIBjBu8OGDHyn2oSq0n7LedVrRzDpSvkBk8UgKPWrLDGz8hkVnlGI6stI/
	 4AASJBierxEGDEgrxKOW+q7SdQVeYCHUToyMoQKPDHsOYb+Zk8JWw1aESgO8irb35d2fd
	 KlKvTPwsez516dizdWc9ekmE+AYaifIOn30G9G53jWVi8NMA1wRSj9JpgTunv1pSeQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGby1nyn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4629B606A31A
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 16:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4629B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGby1nyn
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70bf1671c21so1280983eaf.1
        for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 08:46:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798044381; cv=none;
        d=google.com; s=arc-20260327;
        b=Q/1GoTCLKJMyhEKBGqMqkJ+K+ZqVuSYcvrvf0DKg7cDWe7y/6si6+coOCE7g7G8chY
         ftHD4ImPU4oEmRtAiaSa+UK0vknGGrTCNxJFNaz1rjASSNWLaOXf2IB5xcqDDbL+3rEQ
         PjATr0TSGfq+kAoSwjBaTULHV62DnVnno9z7sWGi4xTHYD3YyYN5Sk0FiOIicKA3ryp9
         lQjT/bqixOcpY+ObDOdVH7mU8M7wGExYggTdcQGrPXieTh+rGwABzhT35dt9UcksDRwN
         H6sMaPgYQYe1VfoU6g5EGiDhB8jYhNcPXVqFcczoxltWaVlNWh6sAIxKrf/cgilu+c2E
         4t+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vzk8/pL0Fdfryb4zn3Xk3UNdPgk83uLWmKcCFWwQ7aw=;
        fh=rFi0s4zb7gEv7DVDZxQvAznlkwsrYBj55GXaFkDy1Xo=;
        b=kxnrHyOfHXUcGRN4/P7awVAhRYNlu10Lbf74+5vLAspkT2NJSx+B+0GYLrGCb+c6uo
         CyDVuSnKKJLHOIcEi0Nsm7shrQGolbQ+F7j0xEZDgFn6OCrOd/t+9051Tlj+LkkAmwbc
         2uNvn4V5eknRuQQ7e3blWO7gUPjD2RRjozTephE4+qLMgdqhM0Gbydkcfao8Gx8SUSDp
         hNdKdJ1TNrqYx5QlZOXLYLFYJaJDNXDGJrYL9GTooOugkibBbkX0ekBu1zrwTCWKjWad
         uqz9u0yYjM2SqOuQVIO2UpTclMpuaMIENi3AKJ6zoRx0PPOAc43itPHMIi87WAtHGWQs
         K0vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044381; x=1798649181; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vzk8/pL0Fdfryb4zn3Xk3UNdPgk83uLWmKcCFWwQ7aw=;
        b=VGby1nynepeJxnrhYDeMvQr1PKIA25VV3V048NlJsMInEY2nmuBMgpzdWyYF1L7zRa
         DS3EeZYiQI0SBACFWEeg83TjoG8F8aJMRqZPza9KL+mR9jBXBs3nb35hh70fWOeK290F
         M863ADT1o4wp6pU4qJdC16H8PdwUMNAudVYxBYP0G+KDQsHGxJLdVyJ9DLLfY8d1Q8hx
         +8K0vKB7rJnoY6HTNmEIZW+KIUAz5iWAw33/MEXBaxweTPd0XPMNG15qIuykFo3ENuE/
         OtR2c3GHrW1YQaWWAO5Ps4I74mYqeVE/Ihqen/v0F6Zr0dneVs3IounsUf/Mppxg6f63
         8jEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044381; x=1798649181;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzk8/pL0Fdfryb4zn3Xk3UNdPgk83uLWmKcCFWwQ7aw=;
        b=av7luo0JF+jmFkXhf/K+ZRegdlGi2XLEIq4OZ5E2EyTaizxuN0sv306HWvEFINe/XP
         g0A96PKeA+eXuQ+KbTmHpVbyAJPOgnCInB2jJQwc7ocuDRNCoT0Q4CC6kVPD+3L6dpki
         fDZvGFa+Neb06myF3G7G90UVXz8saXKKyMxbLVxJFGAkr8Y2jO4vb7KDHwHtquR3weud
         Qr1MYtUJdAPvhYAAcmIh8hpI4jR+GXEb4rIHUnTzVByAh1CoshCmAID6v1i6FdMLVfZ9
         ItvVkWekUuqaUHsDcOqnWKmUqW8O1YOzHfWXyMB/zX9lrn4nN4df2PcskXrjfzmTaq7q
         YI0w==
X-Gm-Message-State: AB4q+uG2FAmOicXijhvJEcZRmsF4cTZBskhs4+e72QSzqasEzEynTaca
	e+uPLhNUgGkTyJnzNvAiwSgmlEp/dBHDOTBhfq4qgep4D3oT3oIVt7om4S9syQQ6YGJkoVRNGjF
	NoUhhOmfZg/SNi6udDTEm92RFt3Ee0WvgwaIX42Y=
X-Gm-Gg: AZFdTZeBYzuSymLbXNArrJcv7hCVamoLBvNg6czKM1NskP8jBtpmIDW6T96NfEnojp3
	Z7xW4tBzREmLdufFZ0EQjTHOp/vzIo6DHV2hgUTaabOyb24KIkNZJwEv6IuoliH+QJKuv7TBaYF
	c7TqDANYB1OtHa+9hwUe20phbGzXazgVTI0eQRRgkmuoQV6k+y1g6CZC62Jbm320k0i5qUzJdRi
	ouHuOO076Ozw1nnUC8jI/4SmESQz5F5U6o8NWAWz6wjY/kKoIlC19P27KD+Ceu5Gx43Rlpwen3i
	mwgLY63RQLL3ze807WcaeQzIJBb/5zH02Ba5Sqk4UJ/EVaulCVa69c4DHo1yInv/zkK0+cb+MAD
	iDLSsLpla615Pf1pL848cyBIh6+8jD1j30KKr3g/n9m/bFEVt9hwkWzLDiRYiSkrO012FwStksk
	UNgMRrWruxqy5nog==
X-Received: by 2002:a05:6820:1a05:b0:71d:fd8e:404e with SMTP id
 006d021491bc7-73ac3e0f26amr4584583eaf.24.1798044381070; Wed, 23 Dec 2026
 08:46:21 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rajarshi Chowdhury <mailtorajarshi@gmail.com>
Date: Wed, 23 Dec 2026 08:46:09 -0800
X-Gm-Features: Aa3M54r8P8szujN-ir0V8PBIzzSI3sT40twh0h2G11tCt3IevmfG-eA-DXrKwGY
Message-ID: <CACj4BHeLC_rCrSA7hXkMLzdMuSDLFqpPvfh5-mTdvFx-ao3Lhw@mail.gmail.com>
Subject: [ANN] Ringmaster: choosing the io_uring mode at run time, on top of liburing
To: io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Ringmaster is a small C library on top of liburing, for applications
that cannot know in advance which ring setup suits them.

  https://github.com/rch0wdhury/ringmaster

io_uring makes you choose a mode - interrupts, polling etc. - when you
create the ring. Ringmaster takes that responsibility itself. It keeps
one ring per mode and sends each request to whichever mode is best
right now. It decides when to batch and when to poll, so you get the
throughput of the best setup and spend CPU only where it pays.

It decides by measuring: short trials compare the modes on completions
and CPU time, about once a second and whenever the load shifts.
Polling has to earn its core: by default an extra core must buy 20%
more throughput. You keep io_uring_prep_*; four calls change (get an
SQE, submit, wait, reap).

Results

4 KiB O_DIRECT random reads, Linux 7.0, registered file and buffers.
Same build and same defaults on both.


Server A                 Server B
  Drive
Samsung PM983  Solidigm D7-P5520
  Random reads/s, whole drive                   588k                      1,068k
  Fixed mode + batching, worst phase        20-28% behind     18-37% behind
  Ringmaster, worst phase                          5.4% behind
7.3% behind
  Extra CPU per request, QD 32                 5.3%                     5.6%

"Behind" is against the best fixed setup of each phase, picked with
hindsight. The extra CPU is against a bare liburing loop on the same
ring.

Feedback is very welcome, especially on workloads where this would do
the wrong thing.

Thanks,
Rajarshi
