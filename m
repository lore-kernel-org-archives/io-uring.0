Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752584;
	b=AG7vBvzzBFRhDmGHLCkP3YREJ3+0fhcJkl97rMQ3J8F5R9YdiD6A0f1CTXl7z4CT4MFz
	 BDkvJoPYvAiW7KDlQGe7RvSFqAQQUKIrRwSX5GPkrLepBFOCKGNrkmZaRyGUdw3sHprtx
	 q2YZQpiC70a/+Yu4KSHr+jFKgSt5VY4eQwsePDY7nIlMipDHXNclrcLnyOga6R4VZlUSL
	 /rn764VJuHK9Bm6nmeNQaUaEIA4pwzcxxtb4zpvZVZwbSb8SbAKUiwKXU8h3KcW3WQgLv
	 v3O+fu0/vQGq2875ADoyEfHkhdkFgfHY/yoC+oHXhoqftmu+uuu+OW86lbp8bx/Fw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=U+nQF5vAGDS5e29PQrAuOO9/rmf7mLZ/TbsiZ1/igwI=;
	b=nSV8jup/NlmnDwGCUFbDZM52BYZ1Lyx7ENmuJ/mlkenVw30UyUzJmY2vCaEVl227Zthh
	 6UrglJ1pRcRy0FBbl/y4JzJ7OzU8q/PctqsBeFXBCUuJvExemxCzHqM+x/+lFUyA3u8zl
	 AZzk3eUN3QFSFXJcDSkHgg8yfh1JBQ9T21nIpjdSUxsbpvxDf3u+NyaKdbadTYbV2eimt
	 GPU28RDl0w5OFeVwQDlh18dne49R8OQuetpEnqQXd9Asrkm/Osp7xS/G1eVxyBOYt2Mb8
	 Wd4RKmh4O31zxMQH0X8mI9f0WJiwDGL4i0YgquYtLx05Nd9yytdw5putSHAGdaB8Ogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFwOvABA;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E82606A33A
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 17:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E82606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFwOvABA
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86288992de5so57585a34.1
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 09:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752582; x=1797357382; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+nQF5vAGDS5e29PQrAuOO9/rmf7mLZ/TbsiZ1/igwI=;
        b=aFwOvABAJiysGbWOFHfYL2DhuGqvNk+V2TQRb6fgJBeK8F9jO5AI8OXlk/lQ7oZ44Z
         j/PKv6SPpV2M2T0FrMhonh8ZGr/7HSQp2JcPOPS7/fbIhaYpiTUqA+jyqhnYk/4HWlSb
         Xabjl8R/E6hDHqzVa/cPzbxJ91dna527NxhfXTOuEBz2bdutzC3bBWnurjP3Sr5hLo/r
         FnloBvG3DRrHtqHeW/6g3NnLf7C8lCia219TKBHUiUR5TuwNCujNGfE982rKUgQ3C7Nk
         HL2UpgRA7pikIVhebP/UVehIWQmP1f2eiMclf86trEcYwX/WQf3rDSbjvJiiWJNzrFE6
         O4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752582; x=1797357382;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+nQF5vAGDS5e29PQrAuOO9/rmf7mLZ/TbsiZ1/igwI=;
        b=Z0O358gpbNbgbCvdJwfKUiCmJzg1HYppeyRQ6VXbcknjX60xec/7npUz1EbON1kzoU
         lFVJIVSIVBi9/M2OVZeerHdF8DcemgczKwhslxpaYmmt/x5oKgBL7l/IZ43EJyevC9Az
         EtjM2wdySWHFI0bn6FGBrhp626uv+Cx1ty6oxCLrHc7xxFobBVXRfnG4i6NCEUvLWXcW
         xnPhgKjt2+bbYyhDQg8ziK84UiUU3Pths2kZQn62eAIkn0E3e/Up/AJkT2bcu5hVKfLO
         hBz6FCLGSa5HtkonR0Vjai1klwCyES0bLPuvxezYELQGShyHeR6Oj+BbVXTaJkHawhVL
         4YdA==
X-Forwarded-Encrypted: i=1; AL+hErHpwa/sA+Kg502E6oDzDcM8fxH+zy1m+aNL4BIeXIy7c9zyED3F72WvdNMZphFGrky0ktuCPBguCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8znJVqIuScH616x655HO+ctg6KC2FXkt0olsB5IJ2LrQ18q8kB
	iVoCNmVzLK4pmXb5xHIxgcUUmPFGG2JpIW5BFaT4/7x4ijBpIYJgGQI+
X-Gm-Gg: AZFdTZdr5/aVqQJPM4EMgaoG6CiHiyCozARuJx+XT08+Rc8AwbMO96yl1uhILaWdNRD
	vNLshkbm517kEeGvWVr83ElMcz4qo3UfLc/kyfiJAO0vA4DMrAF1vrbiplwvO5+SwNFtD38oTcy
	fEfRRuc4TxOdkCuugPluu5FgxnpJHb4t7OJt72ec9jhqS5Styvks6eDWJ0Iht7GdQqqRU4T3n9L
	Sr5yBqa+3yve0kGpsv8HPv+rrT3Bx62hEin+prcLypeUIp+LV6LSTBPqHa7hlQwuBr6OHO8L4RY
	dmAj2wp6pDguJ7X/R7L1pmmkzMk4Y/Yadj9ohfG5ashVlBkuqoo3/d4xWA6qfryd2NMoujsNQCf
	bx0CUEaQSUyV/H+wv7FwfVce5n9401u773v+DD3+s8h3QwJYguO96kOdPbMb6j0WCSfL91ujDFR
	0MmoL0xtofeyRmoapu/NA9J5j4zd9InK4Gy+maL3/ezfQl6tds8hBHjlmZWA2zY/Yb71wlSenrY
	AqYcgjO8kPlCotMy4Qt6434NJa3xbHJzRfpeqiI/GBUIqdoYqrg5xjaqu5ywg0XS06jQJzURPZd
	yZRvKwj3vAPjtrhhbs07kuM+3daFJj1E8d3ddPVbWacXy9geadFDE3BTIzBr4+FumGB1Yycz8M0
	FDBkdWtV5D/eUjBuwXca98TO2J3T9m+5eas8mEbN/0ilP8OrMQIbwVc+G+scfUfP7oR3xUCxyDg
	6/4znhIcYv6lR+qxWxpcDmP0B7OYUsm8jrbOYG+5pKeFalPkqW53QkLms=
X-Received: by 2002:a05:6830:25d5:b0:862:c9e7:2d9e with SMTP id 46e09a7af769-8642a1f356emr2543216a34.2.1796752581896;
        Tue, 08 Dec 2026 09:56:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:07 -0700
Subject: [PATCH 1/7] uapi: serial: define framed transmit message ioctls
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-1-07c7754dbdee@gmail.com>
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

Some serial protocols treat an idle interval as an in-band frame
delimiter. Ordinary writes cannot express an atomic sequence of frames
with delays measured from physical transmitter completion.

Define a versioned UAPI for submitting ordered opaque transmit frames.
Each transfer has a post-TEMT guard and an optional minimum duration from
frame start to its completed boundary. A capability ioctl reports the
supported frame and message limits. SERIAL_MSG_CAP_RS485 indicates that
the driver can preserve the framed contract with standard Linux RS-485
mode enabled.

Use aligned 64-bit fields so native and compat tasks share one layout.
Reserve flag and padding fields for compatible extensions.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 arch/alpha/include/uapi/asm/ioctls.h   |  2 ++
 arch/mips/include/uapi/asm/ioctls.h    |  2 ++
 arch/parisc/include/uapi/asm/ioctls.h  |  2 ++
 arch/powerpc/include/uapi/asm/ioctls.h |  2 ++
 arch/sh/include/uapi/asm/ioctls.h      |  2 ++
 arch/sparc/include/uapi/asm/ioctls.h   |  2 ++
 arch/xtensa/include/uapi/asm/ioctls.h  |  2 ++
 include/uapi/asm-generic/ioctls.h      |  2 ++
 include/uapi/linux/serial.h            | 46 ++++++++++++++++++++++++++++++++++
 9 files changed, 62 insertions(+)

diff --git a/arch/alpha/include/uapi/asm/ioctls.h b/arch/alpha/include/uapi/asm/ioctls.h
index a09d04b49cc6..cb2a003ddff0 100644
--- a/arch/alpha/include/uapi/asm/ioctls.h
+++ b/arch/alpha/include/uapi/asm/ioctls.h
@@ -109,6 +109,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	0x5453
 #define TIOCSERGWILD	0x5454
diff --git a/arch/mips/include/uapi/asm/ioctls.h b/arch/mips/include/uapi/asm/ioctls.h
index 16aa8a766aec..9afdc1872f86 100644
--- a/arch/mips/include/uapi/asm/ioctls.h
+++ b/arch/mips/include/uapi/asm/ioctls.h
@@ -95,6 +95,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 /* I hope the range from 0x5480 on is free ... */
 #define TIOCSCTTY	0x5480		/* become controlling tty */
diff --git a/arch/parisc/include/uapi/asm/ioctls.h b/arch/parisc/include/uapi/asm/ioctls.h
index 74b4027a4e80..7e6ec9049266 100644
--- a/arch/parisc/include/uapi/asm/ioctls.h
+++ b/arch/parisc/include/uapi/asm/ioctls.h
@@ -64,6 +64,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define FIONCLEX	0x5450  /* these numbers need to be adjusted. */
 #define FIOCLEX		0x5451
diff --git a/arch/powerpc/include/uapi/asm/ioctls.h b/arch/powerpc/include/uapi/asm/ioctls.h
index b5211e413829..063d65e17bf9 100644
--- a/arch/powerpc/include/uapi/asm/ioctls.h
+++ b/arch/powerpc/include/uapi/asm/ioctls.h
@@ -104,6 +104,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	0x5453
 #define TIOCSERGWILD	0x5454
diff --git a/arch/sh/include/uapi/asm/ioctls.h b/arch/sh/include/uapi/asm/ioctls.h
index 11866d4f60e1..483d634d739a 100644
--- a/arch/sh/include/uapi/asm/ioctls.h
+++ b/arch/sh/include/uapi/asm/ioctls.h
@@ -97,6 +97,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	_IO('T', 83) /* 0x5453 */
 #define TIOCSERGWILD	_IOR('T', 84,  int) /* 0x5454 */
diff --git a/arch/sparc/include/uapi/asm/ioctls.h b/arch/sparc/include/uapi/asm/ioctls.h
index a8bbdf9877a4..ff84d0091f23 100644
--- a/arch/sparc/include/uapi/asm/ioctls.h
+++ b/arch/sparc/include/uapi/asm/ioctls.h
@@ -29,6 +29,8 @@
 #define TIOCSRS485	_IOWR('T', 0x42, struct serial_rs485)
 #define TIOCGISO7816	_IOR('T', 0x43, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x44, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x45, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x46, struct serial_ioc_message)
 
 /* Note that all the ioctls that are not available in Linux have a
  * double underscore on the front to: a) avoid some programs to
diff --git a/arch/xtensa/include/uapi/asm/ioctls.h b/arch/xtensa/include/uapi/asm/ioctls.h
index 6d4a87296c95..f491ba1907eb 100644
--- a/arch/xtensa/include/uapi/asm/ioctls.h
+++ b/arch/xtensa/include/uapi/asm/ioctls.h
@@ -109,6 +109,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	_IO('T', 83)
 #define TIOCSERGWILD	_IOR('T', 84,  int)
diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic/ioctls.h
index cdc9f4ca8c27..0e665b5f7ff8 100644
--- a/include/uapi/asm-generic/ioctls.h
+++ b/include/uapi/asm-generic/ioctls.h
@@ -81,6 +81,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define FIONCLEX	0x5450
 #define FIOCLEX		0x5451
diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
index e6f61538fc28..d80260883d6e 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -187,4 +187,50 @@ struct serial_iso7816 {
 	__u32	reserved[5];
 };
 
+/*
+ * Serial framed transmit message interface.
+ *
+ * A transfer describes one complete, opaque frame.  Drivers advertising this
+ * interface guarantee that the frame can be queued to hardware without an
+ * additional idle gap between its characters.  Timing values are in
+ * nanoseconds.
+ */
+#define SERIAL_MSG_ABI_VERSION	1
+
+/* serial_ioc_message_caps.flags */
+#define SERIAL_MSG_CAP_RS485	_BITUL(0)
+
+struct serial_ioc_transfer {
+	__aligned_u64	tx_buf;
+	__u32		len;
+	__u32		flags;
+	__aligned_u64	guard_ns;
+	__aligned_u64	min_interval_ns;
+	__aligned_u64	reserved[2];
+};
+
+struct serial_ioc_message {
+	__u32		version;
+	__u32		flags;
+	__aligned_u64	transfers;
+	__u32		transfer_count;
+	__u32		completed_transfers;
+	__aligned_u64	completed_bytes;
+	__aligned_u64	initial_guard_ns;
+	__aligned_u64	timeout_ns;
+	__aligned_u64	reserved[4];
+};
+
+struct serial_ioc_message_caps {
+	__u32		version;
+	__u32		flags;
+	__u32		max_transfers;
+	__u32		max_frame_bytes;
+	__aligned_u64	max_message_bytes;
+	__aligned_u64	max_guard_ns;
+	__aligned_u64	max_interval_ns;
+	__aligned_u64	max_timeout_ns;
+	__aligned_u64	reserved[3];
+};
+
 #endif /* _UAPI_LINUX_SERIAL_H */

-- 
2.53.0

