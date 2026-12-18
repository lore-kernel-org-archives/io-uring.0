Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608572;
	b=f0hUEIEFo0CJeObadReiCWf7yBwCE8zqxt5iMbJJF/W/YPplw9T03XePBTBvliX99CVR
	 eayZt6Tl2PE2Xrv3V9EgCRLZD/2/BK7cw+VqRct3r2RBR7VjLWQcZ/K3rmyA1QICTOt0c
	 B9UguXoHX9hWRu7+HP4JGE1IMQwNrWeTh1vEyY4Z0WKx3DrxG5AFnR/QC4MqfL8V0Sh0N
	 T9dzZOiiWRtDxw0+Xz6T6gr6qOfjwsKI0lLnTJACY6KE/FBu3eWeufTqWtKpPt2YszNOy
	 meFWx9a30AOpxr3yG/W/NzkO+TpBAJJU+XZOqOd6qH+9lrJuIIGOnQUx1YbyIu8/ocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=BaHJvnEgbSrobdijWpo7a4D3pxo+P29hHoK9RCCjd5s=;
	b=gBZwEPzLg8Wbzm0VS8rSWU1bDt3MiJbIEkvK/1L/f/yG5PWez+cjLWSpT9G/sW9K59Hm
	 5HD4Y8xm47Qq3A3ue43cVOGhNWypIrtEmYXz7ktx0sV3/zUEDSaUc9vCk/qLAfzST1o6a
	 Qgz2O2L2k84EV8q+pJs2qghoye52eJjJY0mlq6E16bPKr5MwTdHJCNdsCQeWs8RFxKWda
	 71khfAnZbI8wWlYjr51hIL5bgtSSnHdqMQAty/dx7TBmLGeLKsbuy6ke2YyjmmZGa+u0A
	 5iWsfskLrMXrgdD5ilYgB+zVXYU1mfQtfzlwri3qJTAlCXrkXPVPUe/CrzgzhN6lEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pahl2aFl;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225B5606A332
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 15:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225B5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pahl2aFl
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-571c36e48d4so484043b6e.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 07:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608571; x=1798213371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaHJvnEgbSrobdijWpo7a4D3pxo+P29hHoK9RCCjd5s=;
        b=pahl2aFloFRvpZpVkLxwUYd+oKxJfQQvDgV/6GZ0US53tzWlUskMJzxTdiKUzBGaqu
         IAj7WB644c/+QZTuSdLLXleUJawd6Jy9s0xazNBCSA1N8D3VD0q/GXCvyWtLB9K84H07
         Z6WTBxwlv0TmldVHReIOSJlcwrd37xWT4HZY9Dejh+kYzN6SS7BgzxrYFw8DagLbe9s/
         +yx2Pp0ruw+BbIQKj+RhZReIpZakIS1GJeWbj8yrQPL2R5V94GAtumnY+5O89Wy+Z9Uf
         T+y91/mjAFrwsHiu29hnucPpREhfVxv7cmlKetLPOX8Sj95bphXaY21ZovjphnItIjvz
         IT+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608571; x=1798213371;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaHJvnEgbSrobdijWpo7a4D3pxo+P29hHoK9RCCjd5s=;
        b=gD25VE0icJGebmlK7NKxjd4SY+rUQE+IZW4TZN94u4IJ062vcepqeXp7FBFsROh1dM
         cwKko6K4P4SHFsvL3jarxi5w5KSUtyUKgeKtOZ/0/dtA6fN+hdwwnNh/5XlHzX030HqR
         6ycD+aVA0wDw4b7erjdibEurdWX9WOXGrs+Bq30GuJrnLxZtq35z/JeS8ELzVbCn2cqE
         CsiSnqQVpHckvBJ+l6N7cVaJC1fOT+AvxJCOs9ipuRy+G2AGt4jGXAZoIqJmhL7p/ErF
         j6RccLOcRT/WcEk7XXPM4ujS4dTY2o28YQPiAX8RNImrwbmCDttjXqnlE6g87453jP1w
         Hn7w==
X-Gm-Message-State: AB4q+uHB/R03nmYT5w/p1sNu/zToCX77e6oyKLy33nj5EkSb1yD1FXyc
	RuywBkkXxd7YxPb/ZNd8Ka8Fp2GczdrmECKRVKmcWcC9XqKSIDpEJVGKiLmlgebI4ROHm4/+4we
	POGdAemI=
X-Gm-Gg: AZFdTZe8h2tfGSxlzrcx4OhXnKt8Gfi3IkwhzjHdrmXHOlCsJK2Wr9MWTGj3fLUK+M/
	Fi6RG06gCAjA1sbmkP1cmG4HZhZQviZOW79aWxftHXmtxj5tC+9TTis8Dtg/2JCJE7xw8LuZNsS
	VxUUPeaYG6ri8t+4y6vaWP78BD1WZb04hy6R58dd8ydojjLwzuVDNtEIRvroQ01kriPN93zK/s/
	tjPXWkxdCBT2c4hBopbJheUb2FEPICl6YggDN415uf9emsDkzX2eFFG9NQFfcD/OsBi728maRbb
	htdVZbKt6+xQ5D7r6FM+CKpuuwSXIAPkzLTExZWmylSL6y071JChI4lsxwe2ZSv4UE9Zh+xM8HS
	1ytm8UvQtU6WEhK97mX1Skcuewm5QkmbGWHyIeONJ1XNY2+9VqaAjaH7PYcyPO2DVKf1r4GsdzC
	cwEiuxdzRXQHiqNZ4oGKQSeZddsrk8oXhY8B5H6A0f8ZX2PgE5zJsgcHfjLMdkHGn8uxBhU8h2k
	79JorX92FJMNM7cUMDANp1l8KgMCbKxEor9Fswih8e+vZ4cLtsO0/QeNXz4Br6JTIr3EwZqEIpu
	gSffswcaklO7KYQQhmxHBOIcM4UE9h6xDsI+BMA7Cm2BFaxAO/sgajzXg5ExeilHjO/TBQOFUyU
	YU8VWvuX0yOw7ALZ06sjHTglbTWTJqM8GvI3qhb6sgnlN/lhZWW0+8HEVF97/IPxXCv12YF3lWr
	ObTIS/9Zn6ymkmt6w=
X-Received: by 2002:a05:6808:17a3:b0:571:3ee4:9a89 with SMTP id 5614622812f47-58272da8428mr4196548b6e.26.1797608571030;
        Fri, 18 Dec 2026 07:42:51 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d4c39bsm9099587b6e.9.2026.12.18.07.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Samridh <samridh@modal.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261217-test-seqpacket-waitall-v1-1-320500b7fc05@modal.com>
References: <20261217-test-seqpacket-waitall-v1-1-320500b7fc05@modal.com>
Subject: Re: [PATCH liburing] test: add recv-msgall-seqpacket test
Message-Id: <179760856927.24086.17363680586280088475.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:42:49 -0700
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


On Thu, 17 Dec 2026 23:52:26 -0500, Samridh wrote:
> Test that a MSG_WAITALL recv or recvmsg on a SOCK_SEQPACKET socket
> returns one record and that a short record fails a linked request. Also
> test that an AF_ALG receive still waits for the rest of the data, since
> AF_ALG sockets are SOCK_SEQPACKET without records.
> 
> The test fails on kernels without "io_uring/net: don't retry MSG_WAITALL
> receives on SOCK_SEQPACKET".
> 
> [...]

Applied, thanks!

[1/1] test: add recv-msgall-seqpacket test
      commit: 584f718eca039cb2a610cc99d7ac7b2aad8ea71c

Best regards,
-- 
Jens Axboe



