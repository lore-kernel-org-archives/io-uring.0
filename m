Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752586;
	b=F2zp06pZwg0yHzH8kd2EDP1eJRAm3ZdHSUBOKJadj2npno9Q8XDpz8NhFg1rRakLsBcB
	 bYiYsCmwiF0rg6aw/0TK3J1Yb396pEBA74LOkEE8XbLHJXzlbdfExTthbSuK7jBYq8IYM
	 /VOkEK1jxuo7QSRSgPIN39esuo2NfHU6onZ7ymjprsdaAMjv73ZJk9F2+2uNxd0kh5exY
	 ZdZtRde2lvr1XFhSzpLGcQbPLIf9860fszDR1xZ1CCCjkzO96QGamHfd9Z9401RCpkD73
	 rWHm741MoGaRleBmY6qnLZdiEnjLAkaGkz8EsCXTPJ9OtTCfedl5vEw5+6q23Wr7xCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
	b=s7u/nN0ZtnO2RRIzEBfDsWox+ohvhhRmDlbVZABeSo6lX8ABaWppMt/EFm0zUEcewqkK
	 gRvzqTNcmCj2c2hGpuL2lyTQK/Hqtj9gjqoskFgUqTQVH6Tcubf2tXx+8vvT6fQdle94d
	 T15EafYiYvqCS7Wkn9iVR77LRC3fJHjtRR3NZbOgjma5BVwD1AHtZ+/DCh0hZ7Cy2je45
	 v82mQnAe9hnAikFicTaABlMyAFiX2BYOaWPqiERFEAhzJypml1P6T8xLHMrVTBK++VZzr
	 FYUSa610DRCWYjyKMJkycF1pQT8tQS+M0BInKkO/76dBVbkuRpe6bVhItBUx1ZsTCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F64606A6B3
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F64606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70b875f6f13so15510eaf.0
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 09:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=h904UEScOZQSPBWVGoEx48WcSNlNeICiBKgGFsTtNqiaO6MJXRDEu6ZTYoRxd34AhX
         uogkfQedDyBpnIu+7jSosJ3aXRLDj3BU8Z/sf7VClrjnrCgDdsMzT00OZgThAVV6e7lR
         9I/lfuuYayLwguRhgrb5jyehrMGuMDg+cvdzFC3yJUpotbQZiDY+kZo8989Vso/73Hq9
         GYGrBb10PezuNJXioX9ShCAGrR4f2jRGTMgtBARyHQXKbTNYjRyYfM8a6j4DyVUiio+a
         Pf5MMoH9vlo0I8Sm1qmAPxVQi3LcFt0O82JWIP3+PaLt6D3v51BM/fwaT4F8a4EKllBZ
         q9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=l/R+Y5/r2du9bZAdheUlbeqzxcrr9kBHSu4y0Q22QQccOwfc/LmUPA6Hwr0HBiZmxT
         3XHXJA5DUeYjMNO/xBj9OW/zQlo3aKgyy4mYaCQ1BtBTsXGKyhWTj1ngK1evZv1ZAUb4
         +aV/LYGprahLTnJ3wsrtmd9C53plfF1RpPkckoUvYZ0Pa9dzMFTvEIwO4uJxZLswZ5Em
         eLgnQ4+WubdPjPUjeJDj+j3pok06MF6LxFN1icwkiSFlq2NVIqAT02YYuw8Eeq4pDVnF
         AMyNuK2pqn33n+YHbPe/1Sl5vk/1CcN1+JvFhdFgrIDttZQrwG5x8pLsf5TqprX/XOmW
         g1cQ==
X-Forwarded-Encrypted: i=1; AL+hErHxtykBPeYt8xgJxPS/rcoAzDSWijo1YWrBqxLJDfkHWIhqqeom/40QBxzXVMaVuGXxskYLV4NkCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/J20wNIa6a7X3qR1A52TGxp5uScVPYmSf6LSoJNn4QkCKz5kaH
	IMNjUUG+L8Apn1MpnYWZbVxaaAOuk2O7ph8VEUyL8GsqpSbl1qlwZU1W
X-Gm-Gg: AZFdTZe3STu+HDe8sqivIoxHBXhYOKpEFtAGYE/BQlH9DNaDoY/Zv+ttHR5Hg3ECyqy
	IZ5bHVEVTf8fbOm5KbPBm2i6CPVWAo98vdgFJIVVfyAOwZTNnTpR+Lg4aqKRvR1lpDbedrdwpHU
	6viQFgL37MMWZXooHK9aOe6hrza8q3oxrE5pPnmJ2LtUt8pkEuZQ4G2ObtlSfiY/i7nFi3/Xdcr
	8ovBvuWj5Pebljph3RSkCIspayGemz7oQtrCFYJAIf0kPdGMQLHnKHqKmd+XO2QMHul7CiLh+0l
	tay7bH6FOD/9egorscix1AI1wzdWBOxtDUhFy5hHyxDiOK7GKjoQon6MVZbPpOMgrlFfIAeoT1h
	NEZ8pIxRy5RTdnkOT6zaRL8B3sNI+MN5oNEDFpC6db5iNmYhNWhhaONmua3F2kC8BuJ2kv2Ix6x
	DXMD4fjDcWCsGSaa3eHxbOWzV42JKpaM/KEte9w0VmibCCgTHJRcclrCeCmqKUaA9ro3IjrlRIG
	Sug6/LcPu65Jx9zowXsx+GWGaik39klXlMX0JhL3W45zXhoKHA2L5O4rYbVrJaYGjxhCqkdBPkW
	siIYeSAs6xIrSDdEuqKcUB+2TMaMaZ35F3iXGpfYiGdUBvSkN5POqWJR4VDrFDhjw1kvhcgGYEX
	JxNbFudk9CmFZaUQiBU1wbGg6iuLN9Cq1QGo9+wGSk2ZMDgymaXyd4dts+PApXddtwuGi4xKGqp
	nABUX3qnrfojkUh1nlT1dEUnimM4fAlP8GPfly98JZHBKqMlq6Yl/FPBU=
X-Received: by 2002:a05:6820:a788:b0:709:fa95:9929 with SMTP id 006d021491bc7-71c29b6c493mr224091eaf.62.1796752584530;
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:10 -0700
Subject: [PATCH 4/7] serial: 8250_dw: enable framed transmit on standard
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Standard, unquirked DesignWare APB UARTs use normal 8250 THRE/TEMT status
and have a known transmit FIFO depth, discovered through the component
parameter register or supplied by firmware.

Advertise framed transmit for those ports. Limit the FIFO/PIO path to the
smaller of the FIFO depth, transmit load size, and 256 bytes, keeping the
interrupt-disabled load bounded. Generic 8250 DMA may raise the runtime
frame limit after DMA starts successfully.

At this point 8250 registration has not yet initialized an unset
transmit load size from the FIFO depth. Use that depth as the default
while retaining an explicit smaller load limit. CPR-only ports can then
opt in independently of firmware properties.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..a98654392837 100644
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
@@ -637,6 +639,7 @@ static int dw8250_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct dw8250_data *data;
 	struct resource *regs;
+	unsigned int tx_loadsz;
 	int err;
 
 	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -767,6 +770,14 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
+	tx_loadsz = up->tx_loadsz ?: p->fifosize;
+	if (data->pdata && !data->pdata->quirks &&
+	    up->capabilities & UART_CAP_FIFO &&
+	    !(up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				  UART_CAP_RPM)) &&
+	    !(up->bugs & UART_BUG_TXRACE) && p->fifosize && tx_loadsz)
+		p->framed_tx_max = min3(p->fifosize, tx_loadsz,
+					DW_UART_FRAMED_TX_MAX);
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

