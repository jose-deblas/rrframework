<?php

use PHPUnit\Framework\TestCase;

class IndexTest extends TestCase
{
    public function testHello(): void
    {
        $_GET['name'] = 'Fabien';

        ob_start();
        include __DIR__ . '/../public/index.php';
        $content = ob_get_clean();

        $this->assertEquals('Hello Fabien', $content);
    }
}