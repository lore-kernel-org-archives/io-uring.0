Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=xxoI4RAHGNyOKuh4jCh9FUx5Q4aU472YC+X8B2TR/suiIMlLl0wIRRaVnyRP/75C6F93
	 9Rpf49YLU2ZGG3KUQJf36GGvl9/k7RnBgOq0Y8Mv6i8qelRjqzo3fbtxH/sALjLBw61Sc
	 4lP68vncMtXnAdrgEQljC0oowcmTfSj2wVziT7iaCnbNSL7/i7tIG1cE5wQAh84cg1/ex
	 sJSMQrKctwujUTIiy0BI9geMK5IhpB9X6QxyOPUKH/cFu0xGflYJWPeDy9UTg/vV1S2iw
	 ECNtol96xRmfku+ewycTFmfgzZ4ZxfRW+XOXonsyon1tsrGBZmoOsNx6buf2knWkhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=gcqy7ofqEuMV6PdtLp2jg7ICPj7vRCkn6WdwMJs0Tpl6VSlULARVi6eQbmtFhNphuod9
	 Q0Hc9K8uQNu0LmokRG9Wz33D3Yk4c+swllYFXZbFsZN5dd2AWqpXEvJOW66U+ejT25hIz
	 atEOGCiqHSXwon2xnt2zS8jX1dFJ2CMoLhGMjDeyuM7GmEvkja1xVWrcBgGOjvZQnhrhZ
	 1mld/BaLDZPLGndvS9Uwi6BrPWo64ukMQ1/s1BJ8bOcYFYx4tyKdst2P/sm1vrmprSVVP
	 3WAJfIp0cVRqGm8mc2IWZvcuzkZptJVOgT0yvL20AfUdUp4usFyd99Od0ucy/bUcK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE96D60A2633
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE96D60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48e94879f02so11198fac.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=0IPRseQ3B2mLTr+GkzDKUl2Eb0tdsE5S5U5nxJcogN0AjEOTNYgAzOOZoN3ltozbDJ
         8dCX2KX9BrUS+qRBl/fyYym/hZXD2MPGi2pSgQYCZlhbaHig9dQ1JCPZx7HgvxUILNTg
         EmASxwNluj7bwtlk0hSF2T8ADD/h7nK+Hz921w6vgvqI/FhnQMaAvAfiN8iaanr/TlUa
         OFA1LfRnotcAMHFPqH58nq1Up8bt/IRbJCuBoagPS0sjVRIzmx7K2E0V47dJNzezcrox
         qlmb035Uh7gfcNX5ur9+poB8nujV91rSf18iFf5bPvzmNYfm1DfS3jAHZczZ6/uW/Fm4
         8d6w==
X-Forwarded-Encrypted: i=1; AL+hErENTQHfH5plXLF7xl2vMeXA1J9mTABKMIXV3mqxyeznJezuEnYs7zRXAdKqLGRYco1A97YNNhRnzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gHOTh8g7tICMuxRwc09VB7bCeXvbPHzjURIQIL7bvSFg9Ot4d
	xy3wDCdhT0yQjBmJZcRYZTWhKdhzv+U2RDRWObaXlXa2Jq/UfxW/9yWg
X-Gm-Gg: AZFdTZf+giDI13IR5mJlYmBHGNX2k6/sasVr/563moliLL9KTjTSnGNToTR6NPk1RDv
	XfS0EwVFHcPgwZbz3hfSiTs0JLleDlmfnFs6MJcSoAyRo1q2xNd10CEcaO657Wa2fwAVlq1+GoN
	cwhtaJ1hpxRY8ccnGUhDGjFh19hs/CP/Lu6Y65TKqNnL2icHM9s+Gpn5wAeq9HG7QCY2YbGdNZG
	ORENnoHELjx7ot0+OzHhradhCka0eRAa4Vne+D/F0IBWiIG9PeFNOUYiwk+Zl0jUlQ934X9V4wg
	dPsyOr0sP9a2p0ULUNB/7qtjlViENlKqvgsXNuu+V3B9eA8jvy/uNqle0T6gAbHUwnZg4HJg+z1
	3bL/zbgkxapLWttt+aF7v5UcuE2n1SYBJNEumd5xyIUfLh5C5m0GTIq1+NQadyh18Z/bimzg5h3
	5jSz15MlCUe9kzYVRFTGVoKd/W4YKoZmassdFJXxV2SoCl4vYHcJ2raH5z74ewonkEUc4J/CBgl
	6Dp5f44DVe1VWXprlPdosqakdi9O8RHqKavLFax2fiXHEJzU4Z4lOdO9d/A6LEpuxlJem/+qoib
	C0weVtLD/Ya4SW5gSPdv8v6QcV0VJyNPny/GS1zalTYHvbdBESg5IKoUTqbEWyH3xuuh0DYt5qm
	U6RwDib1aPtQFX194Op+fvqXKgrHAGujPano5Bd10MK0PtLwso1od49hx2EzRXoPlEZurJjvBDm
	2ftzKhSuDd1Cm7Rp8lUs8Ia/auxCMoPvLKp5bBk/w2CnqJX7oxjyXQwOw3vxP55h03Hk2uUVxOk
	vuwdQ==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

