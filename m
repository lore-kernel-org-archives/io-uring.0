Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930924;
	b=YMPHx49pvXemP2sZfBpUC4iEJZZ96dXUzsfMVScEXKamgobXYMMdvq061vlgs5qB6J5I
	 RjWJurhxzZX5d7rDlWGprkOEWbnFLPQ9DaU5221W4ZOuRohXCermovyjOLAzvENw8IGb8
	 aRyxAPB5mXd4dzftUyiiAu7pmzWkg1jM4Pz5/2KWrISf7DtJnHvvzyIg+34h0MvI12hYK
	 EKj3JpyipVf5SHwda4Xjup+A6wriKzNWZ3LVugzohFVopqqhvJSZwWAsqu9KBwD7ng/r/
	 UJPDL98rkQ5xEhn7/uuN7p1Uj4AlkJQMzuvzX73fGP9NCNT/Kmt//EdOsuYgayvFInw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=39u/VmR1MBmEX9PcCanqabgQy+Alt172d9uCG9MtiWw=;
	b=SXbLj+7Vtf7rSQM4ORq1AcCu4DAHBQiyx0EZbTKe/hdx4Z+9BJHyrFdO03pw6bQKd+tE
	 7ZoWd6qdh7OWYRwM3wXes+suqAjTprtoleTua4IWM5mL1x3z73zTORbTUiWQ/85FDbHhX
	 IlgW6X1z09AYXfS/M2O3e8bqSxeUvNbf80T1oUy0pu4M+2iiKXTAr+puh+U1RoikuuiNp
	 R19N9Tt1ImHcSG1WNtDTnrvvznKt9J+qXmUo/z5hFsPbbRTaU5HUS7Q8Pz1Rr9Sx5Pbgb
	 sDwzFDTFOUVg0ggFw5EHO0oljVZAQnva/Yl6Ze0Y+ye5p1wU80FlpAr+vfRgi+xMelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLexZUiz;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865A3606A6AC
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 19:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865A3606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLexZUiz
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4d198f1a591so193291b6e.2
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 11:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930922; x=1797535722; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=39u/VmR1MBmEX9PcCanqabgQy+Alt172d9uCG9MtiWw=;
        b=GLexZUizmwbGcSAiL8DAju6G/1WhmImFL+8Le7E8ii1Gba+WpuzVFBAeyKu9eyrzOa
         DXVoSwWHGbnvRoWJp80wrqOd6gi3Yw6GNo2OErM1rab6cwhrDZ44f5haqZ6c5GxT3AuI
         rgOKOXWmCQFgwuyp1VVc0v5Ep5BBAgQTLV2TLfYug1zmo+hCTXvdW8r5sUOtG12xx0fa
         p4oNgwEEE5YQ07dvW0ZKYZOCczcHxGAwhOOUzTmSZxo9+shOCapA+Oox57a2j3kmgyt5
         CS8V2BtIR5by9wQtj0RldA6L3qbEk4TbuovWrZuHeuzTuRWJmXQ3GbP/RbltfchQ0Z+1
         l/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930922; x=1797535722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=39u/VmR1MBmEX9PcCanqabgQy+Alt172d9uCG9MtiWw=;
        b=Xpmi5sX249Y07GPp9GYLkxpaRU3ryemdAg+EiTzOfgFs7VX8ZWJXGQX5kUVtr6xGYP
         gY7RYNHhmrIGESNYoDOK76TdIRbOaKi7iT53Djf+L6tOdjAAPL8NoSVcDiVNt4R00ZH9
         EpcHE+Mppy+SZ51lTgfcxpsOvmcuzfNeZiI8IFcIc3uECo2eys8IVUcxXHL8aJRwreCP
         uiw20ZD0s95OFonnWJV3h0lJYcI6vTkx6JfIgavdYElqkgyP+soFlpTZu9FhFYqXgd7C
         RKjB2JKmfzwP8U+jgnB6nnXRZjXZfgGP5boR2YVnppTwTqIXSqAJaf9agWKPV5hstU+b
         Ju4g==
X-Forwarded-Encrypted: i=1; AL+hErFWzD/tx057KakD3/ion0321aYWgE6/LZmELFaA0CBIzR2jqD4vOCAQj41iq0WfRRM2dbro/7YeVg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AH698Nskfnce5R3mfSeNOPI9X2DBzhl7KiEWq+hbRVNlrdqim
	GheOrpVtGaxm2vXYS/ViXEfbJjx86enMqTrlUL8JmVVki8FXEqMjWY3m
X-Gm-Gg: AZFdTZcQfceeQELHnZY6EC4GLP+J41VjS71ZQUmj3vYx/xx50W3ztJ6VhN18mfwPqPB
	ctDjLia3OkgWWON4ioaNdtR9r/hWqCFnCRF7pZH1qRFsSYWnAmvoyk5FsKzMe7ptW+jRNAtXcLB
	gtnH/siNGGOvXdB2CuFqhBE4fWM3t79icGVCMrzk0R8YbaJ1UO4XdEElZHDqPRALe34t25GREBn
	mbk2opMbByecEdKbzy1/YiMCvYXIwi0ngosS2613Zcu/p4UaQb+YTvxWArEdJGrebdNIdRbuOl0
	Qxpc7TyeyKD1pqlR0CJDLHTHDSl/+C5FF0qjQ/aT5oPx+F70nVM/x813+k1AAMW2eRhGlzA7+Mk
	sIoGHh72UbIEhg4CMmaBVMi2A227HynIscfLgZ1FA52Dpk8hkQGoP9DlK2bj5GgfzvLWREpkTgx
	NU5SkaFaqTa0jTUlZ4sjgJ3mPIovKMUWINdL/Bsoy7UYdKJdu2LeGa7axzkLVaUN59ivrdMhZYa
	+l59JquM27BDvyc6ORNvcm2iEvLf2x5lZV4nCdAZayefMOKKjOU9CCHhoFm3nNwSA0cbxmnKj/y
	RKijSkCt1OfGAa12/6V8QYeXUcyNu3eKEZzmEVlRegIaaUMdv0gQmCGXJzRT0uRDgvYZdwyu0Y5
	2OBL30ekDHYIp7AnUN2F8VN8VJbdBcx9pS/Y7hI3rrTh/co+Dbv3wcdHryyFCu/X/hMCX7Bxrjx
	yKGZFbFY/UJwKslDbQ0b1fYtxcVvIFbvHLIUvvdCEqEAjGjJIaZzs59iwDTSgXtMb3kseMDXvcZ
	/mO
X-Received: by 2002:a05:6808:19a4:b0:503:8f9d:f11a with SMTP id 5614622812f47-57fc625ae94mr401989b6e.29.1796930922380;
        Thu, 10 Dec 2026 11:28:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:31 -0700
Subject: [PATCH v2 1/8] uapi: serial: define framed transmit message ioctls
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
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

Some serial protocols treat an idle interval as an in-band frame
delimiter. Ordinary writes cannot express an atomic sequence of frames
with delays measured from physical transmitter completion.

Define ioctls for submitting ordered opaque transmit frames.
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
 include/uapi/linux/serial.h            | 42 ++++++++++++++++++++++++++++++++++
 9 files changed, 58 insertions(+)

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
index e6f61538fc28..309a91ea73c7 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -187,4 +187,46 @@ struct serial_iso7816 {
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
+	__aligned_u64	flags;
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
+	__aligned_u64	flags;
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

